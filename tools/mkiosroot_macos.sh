#!/bin/bash
# Native macOS builder for the iOS 16.7.16 (20H392) Case-sensitive Journaled HFS+ root image.
# Usage: sudo tools/mkiosroot_macos.sh OS.dmg SYSTEMOS.dmg APPOS.dmg OUT.img [SIZE]
set -euo pipefail

[[ $# -ge 4 ]] || { sed -n '2,3p' "$0"; exit 2; }
OS_DMG=$(realpath "$1")
SYSOS_DMG=$(realpath "$2")
APPOS_DMG=$(realpath "$3")
OUT="$4"
SIZE="${5:-10g}"
[[ ! -e "$OUT" ]] || { echo "refusing to overwrite $OUT" >&2; exit 1; }
[[ $(id -u) -eq 0 ]] || { echo "Run with sudo so root/mobile/_logd owners are preserved" >&2; exit 1; }

WORK=$(mktemp -d)
MOUNTS=()
cleanup() {
    for m in "${MOUNTS[@]}"; do
        hdiutil detach "$m" -force >/dev/null 2>&1 || true
    done
    rm -rf "$WORK"
}
trap cleanup EXIT

attach_ro() {
    local img="$1" mp="$2"
    mkdir -p "$mp"
    if ! hdiutil attach "$img" -readonly -nobrowse -mountpoint "$mp" >/dev/null 2>&1; then
        hdiutil attach -imagekey diskimage-class=CRawDiskImage "$img" -readonly -nobrowse -mountpoint "$mp" >/dev/null
    fi
    MOUNTS+=("$mp")
}

attach_ro "$OS_DMG" "$WORK/os"
attach_ro "$SYSOS_DMG" "$WORK/sysos"
attach_ro "$APPOS_DMG" "$WORK/appos"

hdiutil create -size "$SIZE" -fs "Case-sensitive Journaled HFS+" -volname "iOSRoot" \
    -layout NONE -format UDRW -ov "$OUT.dmg" >/dev/null
mv "$OUT.dmg" "$OUT"

mkdir -p "$WORK/root"
hdiutil attach -imagekey diskimage-class=CRawDiskImage "$OUT" -readwrite -owners on -nobrowse -mountpoint "$WORK/root" >/dev/null
MOUNTS=("$WORK/root" "${MOUNTS[@]}")

copy_tree() {
    echo "Copying $1 -> ${2#"$WORK/root"}"
    mkdir -p "$2"
    rsync -aH --numeric-ids "$1/" "$2/"
}
copy_tree "$WORK/os" "$WORK/root"
copy_tree "$WORK/sysos" "$WORK/root/private/preboot/Cryptexes/OS"
copy_tree "$WORK/appos" "$WORK/root/private/preboot/Cryptexes/App"

DSC="private/preboot/Cryptexes/OS/System/Library/Caches/com.apple.dyld"
mkdir -p "$WORK/root/System/Library/Caches/com.apple.dyld"
for f in "$WORK/root/$DSC"/*; do
    ln -f "$f" "$WORK/root/System/Library/Caches/com.apple.dyld/${f##*/}"
done

for c in OS App; do
    (cd "$WORK/root/private/preboot/Cryptexes/$c" && find . ! -type d ! -path './System/Library/Caches/com.apple.dyld/*') |
    while IFS= read -r f; do
        f=${f#./}
        if [[ ! -e "$WORK/root/$f" && ! -L "$WORK/root/$f" ]]; then
            mkdir -p "$WORK/root/$(dirname "$f")"
            src="$WORK/root/private/preboot/Cryptexes/$c/$f"
            if [[ -L "$src" ]]; then cp -P "$src" "$WORK/root/$f"; else ln "$src" "$WORK/root/$f"; fi
        fi
    done
done

DB="$WORK/root/private/var/db"
install -d -o 272 -g 272 -m 0751 "$DB/diagnostics"
install -d -o 272 -g 272 -m 0755 "$DB/uuidtext" "$DB/diagnostics/timesync"
for d in diagnostics uuidtext diagnostics/timesync; do
    install -o 272 -g 272 -m 0644 /dev/null "$DB/$d/.migrated"
done

install -d -m 0700 -o 0 -g 0 "$WORK/root/private/var/keybags"
printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' \
    '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">' \
    '<plist version="1.0"><dict><key>KeyBagKeys</key><data>U1dFRVQ=</data></dict></plist>' |
    install -m 0600 -o 0 -g 0 /dev/stdin "$WORK/root/private/var/keybags/systembag.kb"

python3 "$(dirname "$0")/chenfeng-root-tweaks.py" "$WORK/root"
df -h "$WORK/root"
hdiutil detach "$WORK/root"
MOUNTS=("${MOUNTS[@]:1}")
fsck_hfs -f -n "$OUT" || true
ls -lh "$OUT"
