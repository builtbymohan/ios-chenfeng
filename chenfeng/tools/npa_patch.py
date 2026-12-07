"""Patch NpaDxe.efi: neutralize the npa_create_node both-fns check.

The check (stock NpaDxe.efi, function npa_create_node, ends ret @0x6704):
  0x6560: ldr x8, [x25, #0x18]   ; resource def
  0x6564: ldr x9, [x8, #0x10]    ; create_client_fcn
  0x6568: cbz x9, 0x6574         ; skip if NULL
  0x656c: ldr x8, [x8, #0x20]    ; create_client_ex_fcn
  0x6570: cbnz x8, 0x6820        ; FAIL if also non-NULL -> assert npa_graph.c:944
  0x6574: str x27, [x25, #0x40]  ; pass: store node

Patch: 0x6570 cbnz (b5001588) -> NOP (d503201f), so execution always
falls through to 0x6574 and the node is created normally.
Safe because the client-creation call site (NpaDxe 0x2dd4) already prefers
create_client_ex_fcn when non-NULL and falls back to create_client_fcn,
so both-set is not ambiguous at runtime; the assert is a strict
validation, not a genuine ambiguity.

Usage: npa_patch.py <stock_efi> <patched_efi>
"""
import hashlib, sys

stock_path, out_path = sys.argv[1:3]
d = bytearray(open(stock_path, 'rb').read())
assert len(d) == 0x13000, f'NpaDxe size {len(d):#x} != 0x13000'
off = 0x6570
assert d[off:off+4] == bytes.fromhex('881500b5'), \
    f'bytes at 0x6570 are {d[off:off+4].hex()}, expected 881500b5 (cbnz x8, 0x6820)'
# sanity: the surrounding check instructions are stock
assert d[0x6560:0x6570] == bytes.fromhex('280f40f9090940f9690000b4081140f9'), \
    f'check prologue changed: {d[0x6560:0x6570].hex()}'
d[off:off+4] = bytes.fromhex('1f2003d5')  # NOP
open(out_path, 'wb').write(bytes(d))
print(f'stock  sha256 {hashlib.sha256(open(stock_path, "rb").read()).hexdigest()}')
print(f'patched sha256 {hashlib.sha256(bytes(d)).hexdigest()}')
print(f'patched 0x6570: {bytes(d[off:off+4]).hex()} (NOP)')
print('NPA PATCH OK')
