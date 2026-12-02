#!/usr/bin/env python3
"""Boot either the chenfeng bare-metal shim OR a SWEETXNU payload in QEMU virt.

Usage:
  qemu-chenfeng.py --shim shim/out/Image-qemu OUTDIR [--secs 4]
  qemu-chenfeng.py --payload payload.bin OUTDIR [--secs 20] [--kernel K]
"""
import argparse, json, os, shutil, socket, struct, subprocess, sys, time, zlib

FB_BASE, FB_W, FB_H = 0xe3940000, 1236, 2750
FB_STRIDE = FB_W * 4
PAGE = 0x4000
STUB_PA = 0x40200000
BOOT_LINE_LENGTH = 608


def write_png(path, raw):
    rows = []
    for y in range(FB_H):
        line = raw[y * FB_STRIDE:(y + 1) * FB_STRIDE]
        rgb = bytearray(FB_W * 3)
        rgb[0::3], rgb[1::3], rgb[2::3] = line[2::4], line[1::4], line[0::4]
        rows.append(b'\0' + bytes(rgb))
    chunk = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d))
    png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', FB_W, FB_H, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(b''.join(rows), 6)) + chunk(b'IEND', b'')
    open(path, 'wb').write(png)


def decode_shim_screen(raw, font_bytes, scale=3, margin_x=48, margin_y=128):
    """Decode shim/console.c 3x framebuffer console using font8x16 bitmap table."""
    # font8x16 has 95 glyphs (0x20..0x7e), 16 bytes each (MSB-left)
    glyphs = {font_bytes[i * 16:(i + 1) * 16]: chr(0x20 + i) for i in range(95)}
    ch_w, ch_h = 8 * scale, 16 * scale
    cols = (FB_W - 2 * margin_x) // ch_w
    rows_n = (FB_H - margin_y - 32) // ch_h
    out_rows = []
    for r in range(rows_n):
        line = []
        for c in range(cols):
            g = bytearray(16)
            x0, y0 = margin_x + c * ch_w, margin_y + r * ch_h
            for gy in range(16):
                off = (y0 + gy * scale) * FB_STRIDE + x0 * 4
                for gx in range(8):
                    px = struct.unpack_from('<I', raw, off + gx * scale * 4)[0]
                    if px in (0xffffffff, 0xffffff00):
                        g[gy] |= (0x80 >> gx)
            line.append(glyphs.get(bytes(g), ' '))
        s = ''.join(line).rstrip()
        if s:
            out_rows.append(s)
    return '\n'.join(out_rows) + '\n'


def extract_font_h(path):
    import re
    txt = open(path).read()
    vals = [int(x, 16) for x in re.findall(r'0x[0-9a-fA-F]{2}', txt)]
    return bytes(vals[:95 * 16])


def build_payload_image(payload):
    magic, ver, nsegs = struct.unpack_from('<8sII', payload, 0)
    assert magic == b'SWEETXNU' and ver == 1, 'not a SWEETXNU v1 payload'
    virt_base, entry_va, adt_off, adt_size, kernel_end, phys_base, mem_size = \
        struct.unpack_from('<7Q', payload, 0x10)
    cmdline = payload[0x48:0x48 + BOOT_LINE_LENGTH]
    delta = phys_base - virt_base
    adt_pa = kernel_end + delta
    ba_pa = (adt_pa + adt_size + PAGE - 1) & ~(PAGE - 1)
    top = ba_pa + PAGE
    img = bytearray(top - phys_base)
    for i in range(nsegs):
        vmaddr, vmsize, foff, fsize = struct.unpack_from('<4Q', payload, 0x2a8 + 32 * i)
        o = vmaddr + delta - phys_base
        img[o:o + fsize] = payload[foff:foff + fsize]
    img[adt_pa - phys_base:adt_pa - phys_base + adt_size] = payload[adt_off:adt_off + adt_size]
    ba = struct.pack('<HH4x4Q6QI4xQI', 2, 2, virt_base, phys_base, mem_size, top,
                     FB_BASE, 1, FB_STRIDE, FB_W, FB_H, 32, 0, adt_pa - delta, adt_size)
    ba += cmdline + b'\0' * 4 + struct.pack('<QQ', 0, mem_size)
    img[ba_pa - phys_base:ba_pa - phys_base + len(ba)] = ba
    return phys_base, bytes(img), ba_pa, entry_va + delta


def stub(ba_pa, entry_pa):
    return struct.pack('<4I2Q', 0x58000080, 0x580000a1, 0xd61f0020, 0xd503201f, ba_pa, entry_pa)


def qmp_cmd(sock, cmd):
    sock.sendall((json.dumps(cmd) + '\n').encode())
    buf = getattr(qmp_cmd, '_buf', b'')
    while True:
        while b'\n' not in buf:
            chunk = sock.recv(4096)
            if not chunk:
                raise EOFError('QMP EOF')
            buf += chunk
        line, buf = buf.split(b'\n', 1)
        qmp_cmd._buf = buf
        msg = json.loads(line)
        if 'event' not in msg:
            return msg


def payload_data(payload, va, size):
    nsegs = struct.unpack_from('<I', payload, 12)[0]
    for i in range(nsegs):
        vmaddr, _, foff, fsize = struct.unpack_from('<4Q', payload, 0x2a8 + 32 * i)
        if vmaddr <= va and va + size <= vmaddr + fsize:
            offset = foff + va - vmaddr
            return payload[offset:offset + size]
    raise ValueError(f'VA {va:#x}+{size:#x} not in initialized payload segments')


def decode_xnu_screen(raw, font):
    """Decode XNU pe_serial.c / sweet_early.c 2x white-on-black fbcon."""
    glyphs = {font[c * 16:(c + 1) * 16]: chr(c) for c in range(32, 127)}
    rows, unknown = [], 0
    for row in range(FB_H // 32):
        chars = []
        for col in range(FB_W // 16):
            glyph = bytearray(16)
            for y in range(16):
                offset = (row * 32 + y * 2) * FB_STRIDE + col * 16 * 4
                for x in range(8):
                    if raw[offset + x * 8:offset + x * 8 + 4] == b'\xff' * 4:
                        glyph[y] |= 1 << x
            key = bytes(glyph)
            char = glyphs.get(key, '?')
            unknown += key not in glyphs
            chars.append(char)
        rows.append(''.join(chars).rstrip())
    return '\n'.join(rows).rstrip() + '\n', unknown


def extract_iso_font(kernel_path):
    nm_bin = shutil.which('nm') or shutil.which('llvm-nm')
    out = subprocess.check_output([nm_bin, kernel_path], text=True)
    for line in out.splitlines():
        parts = line.split()
        if len(parts) >= 3 and parts[-1] == '_iso_font':
            return int(parts[0], 16)
    raise RuntimeError(f'_iso_font not found in {kernel_path}')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('outdir')
    ap.add_argument('--shim', help='Path to shim/out/Image-qemu')
    ap.add_argument('--payload', help='Path to SWEETXNU payload')
    ap.add_argument('--kernel', help='Path to unstripped XNU Mach-O for fbcon decoding')
    ap.add_argument('--secs', type=float, default=4.0)
    args = ap.parse_args()

    if not args.shim and not args.payload:
        raise SystemExit('Specify --shim or --payload')
    os.makedirs(args.outdir, exist_ok=True)

    qmp_sock = os.path.join(args.outdir, 'qmp.sock')
    fb_raw = os.path.join(args.outdir, 'fb.raw')
    qlog = os.path.join(args.outdir, 'qemu.log')
    for p in (qmp_sock, fb_raw, qlog):
        if os.path.exists(p):
            os.remove(p)

    # 4G RAM on QEMU virt starts at 0x40000000 -> covers 0x40000000..0x140000000,
    # which includes FB_BASE (0xe3940000) and PHYS_BASE (0xb0000000).
    ram_mb = '8G' if (args.payload or args.shim) else '4G'
    if args.payload:
        p_hdr = open(args.payload, 'rb').read(0x48)
        _, _, _, _, _, _, _, _, pb, ms = struct.unpack_from('<8sII7Q', p_hdr, 0)
        if pb + ms > 0x140000000:
            ram_mb = '8G'
    elif args.shim:
        buf = open(args.shim, 'rb').read()
        idx = buf.find(b'SWEETXNU\x01\x00\x00\x00')
        if idx != -1 and len(buf) >= idx + 0x48:
            _, _, _, _, _, _, _, _, pb, ms = struct.unpack_from('<8sII7Q', buf, idx)
            if pb + ms > 0x140000000:
                ram_mb = '8G'
        else:
            ram_mb = '4G'

    cmd = [
        'qemu-system-aarch64',
        '-M', 'virt,gic-version=3',
        '-cpu', 'cortex-a76',
        '-smp', '1',
        '-m', ram_mb,
        '-nographic',
        '-serial', 'none',
        '-d', 'int,guest_errors',
        '-D', qlog,
        '-qmp', f'unix:{qmp_sock},server,nowait',
    ]

    if args.shim:
        cmd += ['-kernel', os.path.abspath(args.shim)]
    else:
        payload = open(args.payload, 'rb').read()
        phys_base, img, ba_pa, entry_pa = build_payload_image(payload)
        ram_file = os.path.join(args.outdir, 'ram.bin')
        stub_file = os.path.join(args.outdir, 'stub.bin')
        open(ram_file, 'wb').write(img)
        open(stub_file, 'wb').write(stub(ba_pa, entry_pa))
        cmd += [
            '-kernel', stub_file,
            '-device', f'loader,file={ram_file},addr={phys_base:#x},force-raw=on',
            '-device', f'loader,file={stub_file},addr={STUB_PA:#x},cpu-num=0',
        ]

    proc = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    try:
        s = None
        for _ in range(200):
            if proc.poll() is not None:
                _, err = proc.communicate()
                raise RuntimeError(f'qemu exited early ({proc.returncode}): {err.decode(errors="replace")}')
            if os.path.exists(qmp_sock):
                try:
                    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
                    s.connect(qmp_sock)
                    break
                except OSError:
                    s.close()
                    s = None
            time.sleep(0.05)
        if s is None:
            raise TimeoutError(f'QMP socket never became ready: {qmp_sock}')
        s.recv(4096)
        qmp_cmd(s, {'execute': 'qmp_capabilities'})
        time.sleep(args.secs)
        qmp_cmd(s, {'execute': 'stop'})
        qmp_cmd(s, {'execute': 'pmemsave', 'arguments': {
            'val': FB_BASE, 'size': FB_H * FB_STRIDE, 'filename': os.path.abspath(fb_raw)
        }})
        regs = qmp_cmd(s, {'execute': 'human-monitor-command', 'arguments': {'command-line': 'info registers'}})
        open(os.path.join(args.outdir, 'regs.txt'), 'w').write(regs.get('return', ''))
        qmp_cmd(s, {'execute': 'quit'})
        s.close()
    finally:
        if proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=3)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()

    raw = open(fb_raw, 'rb').read()
    write_png(os.path.join(args.outdir, 'fb.png'), raw)
    font_h = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../shim/font.h')
    if args.kernel:
        payload_path = args.payload or args.shim
        font_va = extract_iso_font(args.kernel)
        buf = open(payload_path, 'rb').read()
        if args.shim and not args.payload:
            idx = buf.find(b'SWEETXNU\x01\x00\x00\x00')
            if idx == -1:
                idx = buf.rfind(b'SWEETXNU')
            buf = buf[idx:]
        font = payload_data(buf, font_va, 256 * 16)
        txt, unknown = decode_xnu_screen(raw, font)
        open(os.path.join(args.outdir, 'fb.txt'), 'w').write(txt)
        print(f'unknown glyphs: {unknown}')
        print(txt)
    elif args.shim and os.path.exists(font_h):
        txt = decode_shim_screen(raw, extract_font_h(font_h))
        open(os.path.join(args.outdir, 'fb.txt'), 'w').write(txt)
        print(txt)


if __name__ == '__main__':
    main()
