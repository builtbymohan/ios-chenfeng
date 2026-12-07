#!/usr/bin/env python3
"""Restore peridot's DARWIN_PRINT guard in the unixnu DarwinBoot source.

Root cause (build 32 test, 2026-12-06): DarwinBootEntry calls bare Print(),
and UefiLib Print() asserts Console != NULL (gST->ConOut). DarwinBoot
dispatches in APRIORI before BdsDxe, while the console drivers
(ConPlatformDxe/ConSplitterDxe/GraphicsConsoleDxe) run at the very end,
so gST->ConOut is NULL at entry -> ASSERT [DarwinBoot] UefiLibPrint.c(65).

Peridot's DarwinBoot (peridot-hoshikv/drivers/DarwinBoot, same APRIORI
placement) never hits this: every Print site uses DARWIN_PRINT, which
skips Print when gST->ConOut is NULL. The newer unixnu DarwinBoot
(1483 lines vs peridot's 920) dropped the guard. This script restores
it verbatim: one macro after READ_SYSREG, all 21 bare Print (L" sites
become DARWIN_PRINT (L".

The file is LF-only ASCII; replacements are byte-exact with counts
asserted. Run from anywhere; paths are absolute.
"""
import sys

PATH = '/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng/unixnu/drivers/DarwinBoot/DarwinBootPkg/Driver/DarwinBoot.c'

MACRO = b'''/* Peridot's guard: UefiLib Print() asserts Console != NULL, and
   DarwinBoot dispatches before the console drivers run (gST->ConOut
   is NULL until ConPlatformDxe/ConSplitterDxe/GraphicsConsoleDxe).
   Skip the print instead of asserting; Boot() runs after BDS, when
   the console exists, so its prints still land. */
#define DARWIN_PRINT(...) \\
  do { \\
    if (gST->ConOut != NULL) { \\
      Print (__VA_ARGS__); \\
    } \\
  } while (FALSE)

'''

data = open(PATH, 'rb').read()
assert b'\r' not in data, 'unexpected CR in file'

anchor = b'#define READ_SYSREG(Name)  ({ UINT64 Value_; __asm__ volatile ("mrs %0, " #Name : "=r" (Value_)); Value_; })\n'
assert data.count(anchor) == 1, f'READ_SYSREG anchor count {data.count(anchor)}'
assert b'DARWIN_PRINT' not in data, 'guard already present, refusing to double-patch'

data = data.replace(anchor, anchor + b'\n' + MACRO, 1)

n = data.count(b'Print (L"')
assert n == 21, f'bare Print (L" count {n} != 21'
data = data.replace(b'Print (L"', b'DARWIN_PRINT (L"')

assert data.count(b'Print (L"') == 0, 'bare Print (L" remains'
assert data.count(b'Print (__VA_ARGS__)') == 1, 'macro body Print missing/duplicated'
assert data.count(b'DARWIN_PRINT (L"') == 21, 'guarded sites != 21'
assert data.count(b'#define DARWIN_PRINT') == 1

open(PATH, 'wb').write(data)
print(f'patched {PATH}: macro inserted, 21 Print sites guarded')
