#!/bin/bash
# Build the chenfeng (SM8635) bare-metal boot shim and wrap it into:
#   out/chenfeng-boot-v2.img         (boot header v2 with merged DTB + payload/ramdisk)
#   out/chenfeng-boot-v4.img         (GKI v4 boot.img for fastboot boot)
#   out/chenfeng-vendor_boot-v4.img  (GKI v4 vendor_boot.img with merged DTB)
#   out/Image-qemu                   (QEMU virt build for local smoke testing)
set -euo pipefail
cd "$(dirname "$0")"

CC=aarch64-elf-gcc
OBJCOPY=aarch64-elf-objcopy
NM=aarch64-elf-nm
READELF=aarch64-elf-readelf
MKBOOTIMG=../resources/mkbootimg/mkbootimg.py
DTB=../resources/dts/chenfeng-merged.dtb

CFLAGS="-O2 -ffreestanding -nostdlib -fno-pic -mgeneral-regs-only -mstrict-align -fno-stack-protector -Wall -Wextra"
mkdir -p out

build_target() {
    local suffix="$1"
    shift
    local extra_cflags=("$@")
    local objs=()
    for f in start.S shim.c console.c mmu.c fdt.c loader.c; do
        local obj="out/${f%.*}${suffix}.o"
        $CC $CFLAGS ${extra_cflags[@]+"${extra_cflags[@]}"} -c "$f" -o "$obj"
        objs+=("$obj")
    done
    local c_objs=("out/shim${suffix}.o" "out/console${suffix}.o" "out/mmu${suffix}.o" "out/fdt${suffix}.o" "out/loader${suffix}.o")
    local abs
    abs=$($READELF -r "${c_objs[@]}" | grep -c ABS64 || true)
    [ "$abs" = 0 ] || { echo "error: $abs absolute relocations in C objects ($suffix)" >&2; exit 1; }
    $CC $CFLAGS -static -T shim.ld -Wl,--build-id=none -Wl,--no-warn-rwx-segments -Wl,-N \
        "${objs[@]}" -o "out/shim${suffix}.elf"
    $OBJCOPY -O binary "out/shim${suffix}.elf" "out/Image${suffix}"
    local size_hex
    size_hex=$($NM "out/shim${suffix}.elf" | awk '$3=="_end"{print $1}')
    local size=$((16#$size_hex))
    truncate -s "$size" "out/Image${suffix}"
}

build_target ""
build_target "-qemu" -DQEMU_TARGET

# Ramdisk: an xnu payload (tools/mkpayload.py) if given as $1, else an empty newc cpio.
# On GKI v4, ABL only passes vendor_ramdisk in /chosen/linux,initrd-*; embed the
# payload at page-aligned _end inside Image and update image_size in the ARM64 header.
(cd out && rm -rf rd && mkdir rd && cd rd && find . | cpio -o -H newc --quiet | gzip -9 > ../ramdisk.bin)
if [ -n "${1:-}" ]; then
    python3 - "$1" out/Image <<'PY'
import os, struct, sys
payload_path, img_path = sys.argv[1], sys.argv[2]
img = bytearray(open(img_path, 'rb').read())
pad = (-len(img)) & 4095
img.extend(b'\0' * pad)
img.extend(open(payload_path, 'rb').read())
struct.pack_into('<Q', img, 0x10, len(img))
open(img_path, 'wb').write(img)
print(f'Embedded payload into {img_path}: total {len(img)} bytes')
PY
fi

python3 "$MKBOOTIMG" --header_version 2 \
    --kernel out/Image \
    --ramdisk out/ramdisk.bin \
    --dtb "$DTB" \
    --base 0x00000000 \
    --kernel_offset 0x8000 \
    --ramdisk_offset 0x1000000 \
    --tags_offset 0x100 \
    --dtb_offset 0x1f00000 \
    --pagesize 4096 \
    --os_version 14.0.0 \
    --os_patch_level 2025-12 \
    --cmdline "console=null" \
    -o out/chenfeng-boot-v2.img

python3 "$MKBOOTIMG" --header_version 4 \
    --kernel out/Image \
    --ramdisk out/ramdisk.bin \
    --pagesize 4096 \
    --os_version 14.0.0 \
    --os_patch_level 2025-12 \
    --cmdline "console=null" \
    -o out/chenfeng-boot-v4.img

python3 "$MKBOOTIMG" --header_version 4 \
    --dtb "$DTB" \
    --vendor_ramdisk out/ramdisk.bin \
    --pagesize 4096 \
    --base 0x00000000 \
    --kernel_offset 0x8000 \
    --ramdisk_offset 0x1000000 \
    --dtb_offset 0x1f00000 \
    --tags_offset 0x100 \
    --board chenfeng \
    --vendor_boot out/chenfeng-vendor_boot-v4.img

ls -lh out/Image out/Image-qemu out/chenfeng-boot-v2.img out/chenfeng-boot-v4.img out/chenfeng-vendor_boot-v4.img
