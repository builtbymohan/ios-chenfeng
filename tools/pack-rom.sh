#!/bin/bash
# End-to-end RAM-only (rd=md0) ROM packer for Xiaomi 14 Civi (chenfeng, SM8635).
# If xnu/out/kernel.development.sweet exists, packs XNU + ADT + md0 HFS+ ramdisk
# into shim/out/chenfeng-boot-{v2,v4}.img. Otherwise builds the hardware probe shim.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

mkdir -p out
python3 tools/mkadt_chenfeng.py out/chenfeng-hw.adt --d22ap resources/ipsw-x/d22ap.adt
python3 tools/mkadt_chenfeng.py out/chenfeng-hw-highmem.adt --highmem --d22ap resources/ipsw-x/d22ap.adt
python3 tools/mkadt_chenfeng.py out/chenfeng-qemu.adt --qemu --d22ap resources/ipsw-x/d22ap.adt
tools/mkramdisk.sh out/chenfeng-md0.img 8

KERNEL="${1:-xnu/out/kernel.development.sweet}"
CMDLINE="debug=0xc serial=3 cpus=1 keepsyms=1 -enable_kprintf_spam -noprogress rd=md0 launchd_unsecure_cache=1 wdt=-1"

if [ -f "$KERNEL" ]; then
    echo "Packing XNU kernel ($KERNEL) + ADT + md0 RAM-disk..."
    python3 tools/mkpayload.py "$KERNEL" out/chenfeng-hw.adt out/chenfeng-payload.bin \
        --ramdisk out/chenfeng-md0.img \
        --cmdline "$CMDLINE"
    shim/build.sh "$ROOT/out/chenfeng-payload.bin"
    cp shim/out/chenfeng-boot-v4.img out/chenfeng-boot-lowmem-v4.img

    python3 tools/mkpayload.py "$KERNEL" out/chenfeng-hw-highmem.adt out/chenfeng-payload-highmem.bin \
        --ramdisk out/chenfeng-md0.img \
        --cmdline "$CMDLINE"
    shim/build.sh "$ROOT/out/chenfeng-payload-highmem.bin"
    cp shim/out/chenfeng-boot-v4.img out/chenfeng-boot-highmem-v4.img
else
    echo "No XNU kernel at $KERNEL yet; building hardware probe shim images (run GitHub Actions xnu.yml to build XNU)."
    shim/build.sh
fi
