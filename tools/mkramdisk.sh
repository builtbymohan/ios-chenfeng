#!/bin/bash
# Build a minimal HFS+ RAM-disk (md0) image natively on macOS containing our
# ad-hoc signed static Mach-O PID 1 (/sbin/launchd). Zero Android storage touch.
set -euo pipefail
ORIG_PWD="$(pwd)"
TOOLS_DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_ARG="${1:-$TOOLS_DIR/../out/chenfeng-md0.img}"
case "$OUT_ARG" in
  /*) OUT="$OUT_ARG" ;;
  *)  OUT="$ORIG_PWD/$OUT_ARG" ;;
esac
SIZE_MB="${2:-8}"
cd "$TOOLS_DIR"
mkdir -p "$(dirname "$OUT")"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

clang -target arm64-apple-ios16.0 -c chenfeng-init.S -o "$TMP_DIR/init.o" 2>/dev/null
python3 mkinit_chenfeng.py "$TMP_DIR/init.o" "$TMP_DIR/launchd"

ROOT="$TMP_DIR/root"
mkdir -p "$ROOT/sbin" "$ROOT/dev" "$ROOT/private/var/log" "$ROOT/private/etc"
cp "$TMP_DIR/launchd" "$ROOT/sbin/launchd"
chmod 755 "$ROOT/sbin/launchd"

rm -f "$OUT" "$OUT.dmg"
hdiutil create -size "${SIZE_MB}m" -fs "Case-sensitive Journaled HFS+" \
    -volname "ChenfengRoot" -layout NONE -format UDRW -srcfolder "$ROOT" -ov "$OUT.dmg" >/dev/null
mv "$OUT.dmg" "$OUT"
ls -lh "$OUT"
