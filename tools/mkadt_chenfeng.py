#!/usr/bin/env python3
"""Build the minimal Apple Device Tree (ADT) for Xiaomi 14 Civi (chenfeng, SM8635).

Usage:
  mkadt_chenfeng.py OUT.adt [--qemu] [--highmem] [--d22ap PATH] [--dump]
"""
import argparse, hashlib, os, struct, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import adt  # noqa: E402

# Safe low-bank DDR window in Cliffs_SoC.dts above ABL's DTB/initrd (~0xb8000000)
# and below all Qualcomm no-map carve-outs (0xd8000000): 512 MiB (0x20000000)
PHYS_BASE = 0xb8000000
MEM_SIZE = 0x20000000

# Upper DDR bank on 12 GiB chenfeng (clean above 4 GiB)
HIGH_PHYS_BASE = 0x100000000
HIGH_MEM_SIZE = 0x180000000  # 6 GiB conservative window in upper bank

PANIC_LOG_SIZE = 0x100000
SOC_BASE = 0x01000000

# Verified chenfeng SM8635 addresses (Cliffs_SoC.dts + dtbo_0.dts)
GICD, GICD_SIZE = 0x17100000, 0x10000
GICR, GICR_SIZE = 0x17180000, 0x200000
FB, FB_SIZE = 0xe3940000, 0x2b00000
FB_W, FB_H, FB_STRIDE = 1236, 2750, 1236 * 4
TIMEBASE = 19200000
VTIMER_INTID = 27  # PPI 11

# QEMU virt (-M virt,gic-version=3 -cpu cortex-a76)
QEMU_GICD, QEMU_GICR, QEMU_TIMEBASE = 0x08000000, 0x080a0000, 62500000
QEMU_GICR_SIZE = 0x100000
QEMU_VTIMER_INTID = 27

CHENFENG_ECID = 0x4348454e46000001  # 'CHENF' + 1 (synthetic)
BOOT_MANIFEST_HASH = hashlib.sha384(b'chenfeng ram-only boot manifest').digest()

u32 = lambda *v: struct.pack('<%dI' % len(v), *v)
u64 = lambda *v: struct.pack('<%dQ' % len(v), *v)
cstr = lambda s: s.encode() + b'\0'


def node(name, props=(), children=()):
    n = adt.Node()
    n.props = [('name', 0, cstr(name))] + [(k, 0, v) for k, v in props]
    n.children = list(children)
    return n


def d22ap_product(path):
    if not path or not os.path.exists(path):
        return None
    root, _ = adt.parse(open(path, 'rb').read())
    for c in root.children:
        if dict((k, v) for k, f, v in c.props).get('name') == b'product\0':
            return [(k, v) for k, f, v in c.props if not f and k not in ('name', 'AAPL,phandle')]
    raise SystemExit(f'{path}: no /product node')


def build(qemu=False, highmem=False, d22ap_path=None, ecid=True):
    if highmem and qemu:
        phys_base, mem_size = HIGH_PHYS_BASE, 0x100000000  # 4 GiB fits QEMU -m 8G (0x40000000..0x240000000)
    elif highmem:
        phys_base, mem_size = HIGH_PHYS_BASE, HIGH_MEM_SIZE
    else:
        phys_base, mem_size = PHYS_BASE, MEM_SIZE
    panic_base = phys_base + mem_size - PANIC_LOG_SIZE
    mem_size -= PANIC_LOG_SIZE

    gicd = QEMU_GICD if qemu else GICD
    gicr = QEMU_GICR if qemu else GICR
    gicr_size = QEMU_GICR_SIZE if qemu else GICR_SIZE
    timebase = QEMU_TIMEBASE if qemu else TIMEBASE
    vtimer = QEMU_VTIMER_INTID if qemu else VTIMER_INTID

    seed = os.urandom(64)
    phandle = iter(range(1, 2000))
    ph = lambda: ('AAPL,phandle', u32(next(phandle)))

    chosen_props = [
        ph(),
        ('dram-base', u64(phys_base)),
        ('dram-size', u64(mem_size)),
        ('random-seed', seed),
        ('debug-enabled', u32(1)),
        ('embedded-panic-log-size', u32(PANIC_LOG_SIZE)),
        ('firmware-version', cstr('chenfeng-shim')),
        ('system-firmware-version', cstr('chenfeng-shim')),
        ('boot-manifest-hash', BOOT_MANIFEST_HASH),
        ('crypto-hash-method', cstr('sha2-384')),
        ('display-scale', u32(3)),
    ]
    if ecid:
        chosen_props += [
            ('unique-chip-id', struct.pack('<Q', CHENFENG_ECID)),
            ('chip-id', u32(0x8015)),
        ]
    chosen_props += [
        ('certificate-production-status', u32(0)),
        ('effective-production-status-ap', u32(0)),
        ('certificate-security-mode', u32(1)),
        ('effective-security-mode-sep', u32(1)),
    ]
    chosen = node('chosen', chosen_props, [
        node('memory-map', [ph()]),
        node('asmb', [ph(), ('lp-sip0', u64(0x6f)), ('lp-sip1', u32(1))]),
    ])

    cpu_nodes = []
    ncpus = 1 if qemu else 8
    for core in range(ncpus):
        if core < 3:
            freq = 2000000000  # A520
        elif core < 7:
            freq = 2800000000  # A720
        else:
            freq = 3000000000  # X4
        cpu_nodes.append(node(f'cpu{core}', [
            ph(),
            ('device_type', cstr('cpu')),
            ('compatible', cstr('qcom,kryo470') + cstr('qcom,kryo') + cstr('ARM,v8')),
            ('reg', u32(core << 8)),
            ('cpu-id', u32(core)),
            ('cluster-id', u32(0)),
            ('cluster-type', u32(0)),
            ('die-cluster-id', u32(0)),
            ('cluster-core-id', u32(core)),
            ('l2-cache-id', u32(core)),
            ('l3-cache-id', u32(0)),
            ('state', cstr('running' if core == 0 else 'stopped')),
            ('timebase-frequency', u32(timebase)),
            ('clock-frequency', u32(freq)),
            ('bus-frequency', u32(100000000)),
            ('memory-frequency', u32(3200000000)),
            ('peripheral-frequency', u32(timebase)),
            ('fixed-frequency', u32(timebase)),
        ]))
    cpus = node('cpus', [ph(), ('#address-cells', u32(1)), ('#size-cells', u32(0))], cpu_nodes)

    gic = node('gic', [
        ph(),
        ('compatible', cstr('arm,gic-v3')),
        ('interrupt-controller', b''),
        ('virtual-timer-intid', u32(vtimer)),
        ('reg', u64(gicd - SOC_BASE, GICD_SIZE, gicr - SOC_BASE, gicr_size)),
    ])
    arm_io = node('arm-io', [
        ph(),
        ('device_type', cstr('sweet-io')),
        ('compatible', cstr('sweet-io') + cstr('chenfeng-io') + cstr('arm-io')),
        ('#address-cells', u32(2)),
        ('#size-cells', u32(2)),
        ('ranges', u64(0, SOC_BASE, 0x100000000 - SOC_BASE)),
    ], [
        gic,
        node('wdt', [ph(), ('no-pmu', u32(1))]),
        node('disp0', [
            ph(),
            ('device_type', cstr('display-subsystem')),
            ('compatible', cstr('sweet,display')),
            ('canvas-width', u32(FB_W)),
            ('canvas-height', u32(FB_H)),
        ]),
    ])

    fbcon = node('sweet-fbcon', [
        ph(),
        ('reg', u64(FB, FB_SIZE)),
        ('width', u32(FB_W)),
        ('height', u32(FB_H)),
        ('stride', u32(FB_STRIDE)),
    ])

    defaults = node('defaults', [ph(), ('no-effaceable-storage', u32(1))])
    buttons = node('buttons', [
        ph(),
        ('button-names', cstr('volup') + cstr('voldown') + cstr('hold')),
        ('home-button-type', u32(2)),
        ('opposed-power-vol-buttons', u32(1)),
    ])
    pram = node('pram', [ph(), ('reg', u64(panic_base, PANIC_LOG_SIZE))])

    children = [chosen, cpus, arm_io, fbcon, defaults, buttons, pram]
    prod = d22ap_product(d22ap_path)
    if prod is not None:
        children.append(node('product', [ph()] + prod))

    root = node('device-tree', [
        ph(),
        ('compatible', cstr('xiaomi,sweet') + cstr('xiaomi,chenfeng') + cstr('D22AP') + cstr('iPhone10,3')),
        ('model', cstr('iPhone10,3')),
        ('target-type', cstr('D22')),
        ('config-number', cstr('chenfeng-ramonly')),
        ('timebase-frequency', u32(timebase)),
    ], children)
    return root


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out')
    ap.add_argument('--qemu', action='store_true')
    ap.add_argument('--highmem', action='store_true')
    ap.add_argument('--d22ap', default=None)
    ap.add_argument('--no-ecid', action='store_true')
    ap.add_argument('--dump', action='store_true')
    args = ap.parse_args()

    tree = build(qemu=args.qemu, highmem=args.highmem, d22ap_path=args.d22ap, ecid=not args.no_ecid)
    blob = adt.serialize(tree)
    open(args.out, 'wb').write(blob)
    print(f'{args.out}: {len(blob)} bytes (qemu={args.qemu}, highmem={args.highmem})')
    if args.dump:
        adt.dump(tree)


if __name__ == '__main__':
    main()
