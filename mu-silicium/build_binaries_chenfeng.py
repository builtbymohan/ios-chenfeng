#!/usr/bin/env python3
"""Build Binaries/chenfeng from chenfeng's own extracted UEFI drivers.

- .efi/.depex: chenfeng's own, extracted from the stock uefi.img
  (mu-silicium/stock/uefi.img, via fv_parse.py; output dir is EXTRACT),
  matched by FILE_GUID from the .inf.
- .inf: peridot's template (FILE_GUIDs are Qualcomm driver GUIDs; verified
  to match chenfeng's extracted drivers one by one).
- RawFiles (.xml/.cfg/.csv/.bmp/.raw): peridot's copies — Qualcomm-standard
  panel/config files; the set is verified to contain chenfeng's panel
  (Sharp QHD+ DSC cmd, Panel_sharp_120hz_qhd_plus_dsc_cmd.xml) and chenfeng's
  DisplayDxe contains the same panel names. Recorded deviation, not a guess:
  chenfeng-specific O81/O82 panel XMLs are NOT in this set (not referenced
  by chenfengPkg; live DTB panel is Sharp).
"""
import glob, hashlib, json, os, re, shutil, sys

# Workspace root: argv[1], or CHENFENG_WORKSPACE, or the default layout.
# Extracted-drivers dir: argv[2], or FV_EXTRACT_DIR, or /tmp/fv_uefi
# (the fv_parse.py output from mu-silicium/stock/uefi.img).
BASE = sys.argv[1] if len(sys.argv) > 1 else os.environ.get(
    "CHENFENG_WORKSPACE", "/home/hatch/workspace/hakios-chenfeng/peridot-chenfeng")
PERIDOT = os.path.join(BASE, "Mu-Silicium/Binaries/peridot")
CHENFENG = os.path.join(BASE, "Mu-Silicium/Binaries/chenfeng")
EXTRACT = sys.argv[2] if len(sys.argv) > 2 else os.environ.get(
    "FV_EXTRACT_DIR", "/tmp/fv_uefi")

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()

def main():
    # extracted chenfeng drivers by GUID
    ext = {}
    for fn in os.listdir(EXTRACT):
        if fn.endswith(".efi"):
            ext[fn[:-4].upper()] = os.path.join(EXTRACT, fn)
    ext_depex = {}
    for fn in os.listdir(EXTRACT):
        if fn.endswith(".depex"):
            ext_depex[fn[:-6].upper()] = os.path.join(EXTRACT, fn)
    print(f"extracted chenfeng drivers: {len(ext)} .efi, {len(ext_depex)} .depex")

    if os.path.exists(CHENFENG):
        shutil.rmtree(CHENFENG)
    report = {"efi_from_chenfeng": [], "depex_from_chenfeng": [],
              "inf_copied": [], "raw_copied": [], "guid_mismatch": [],
              "missing_extracted": []}
    for src in glob.glob(os.path.join(PERIDOT, "**/*"), recursive=True):
        if os.path.isdir(src):
            continue
        rel = os.path.relpath(src, PERIDOT)
        dst = os.path.join(CHENFENG, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        if src.endswith(".efi"):
            # find the .inf in the same dir to get the FILE_GUID
            base = src[:-4]
            if base.endswith(".patched"):
                base = base[:-8]  # ButtonsDxe.patched.efi -> ButtonsDxe
            inf = base + ".inf"
            guid = None
            if os.path.exists(inf):
                m = re.search(r"FILE_GUID\s*=\s*([0-9A-Fa-f\-]{36})",
                              open(inf, errors="ignore").read())
                guid = m.group(1).upper() if m else None
            if guid and guid in ext:
                shutil.copyfile(ext[guid], dst)
                kind = "patched_name_stock_chenfeng" if ".patched." in os.path.basename(src) else "efi_from_chenfeng"
                report.setdefault(kind, []).append((rel, guid, sha256(dst)[:16]))
            else:
                report["missing_extracted"].append((rel, guid))
        elif src.endswith(".depex"):
            inf = src[:-6] + ".inf"
            guid = None
            if os.path.exists(inf):
                m = re.search(r"FILE_GUID\s*=\s*([0-9A-Fa-f\-]{36})",
                              open(inf, errors="ignore").read())
                guid = m.group(1).upper() if m else None
            if guid and guid in ext_depex:
                shutil.copyfile(ext_depex[guid], dst)
                report["depex_from_chenfeng"].append((rel, guid, sha256(dst)[:16]))
            else:
                report["missing_extracted"].append((rel, guid))
        elif src.endswith(".inf"):
            # verify FILE_GUID is in chenfeng extraction before copying
            m = re.search(r"FILE_GUID\s*=\s*([0-9A-Fa-f\-]{36})",
                          open(src, errors="ignore").read())
            guid = m.group(1).upper() if m else None
            if guid and guid not in ext and guid != "8AF09F13-44C5-96EC-1437-DD899CB5EE5D":
                # 8AF09F13 is XBLCore SEC core: no .efi, its .te/.raw come
                # from chenfeng's own extraction (see sec_from_chenfeng)
                report["guid_mismatch"].append((rel, guid))
            shutil.copyfile(src, dst)
            report["inf_copied"].append(rel)
        elif src.endswith(".te") and os.path.basename(src) == "XBLCore.te":
            # chenfeng's own SEC core TE (GUID 8AF09F13...), extracted from uefi.img
            te = os.path.join(EXTRACT, "8AF09F13-44C5-96EC-1437-DD899CB5EE5D.te")
            shutil.copyfile(te, dst)
            report.setdefault("sec_from_chenfeng", []).append((rel, sha256(dst)[:16]))
        elif src.endswith(".raw") and os.path.basename(src) == "XBLCore.raw":
            raw = os.path.join(EXTRACT, "8AF09F13-44C5-96EC-1437-DD899CB5EE5D.raw0")
            shutil.copyfile(raw, dst)
            report.setdefault("sec_from_chenfeng", []).append((rel, sha256(dst)[:16]))
        else:
            shutil.copyfile(src, dst)
            report["raw_copied"].append(rel)
    print(f".efi from chenfeng uefi.img: {len(report.get('efi_from_chenfeng', [])) + len(report.get('patched_name_stock_chenfeng', []))} "
          f"({len(report.get('efi_from_chenfeng', []))} plain + {len(report.get('patched_name_stock_chenfeng', []))} under .patched names, stock chenfeng drivers)")
    print(f".depex from chenfeng uefi.img: {len(report['depex_from_chenfeng'])}")
    print(f".inf copied (template): {len(report['inf_copied'])}")
    print(f"raw/config copied: {len(report['raw_copied'])}")
    print(f"GUID mismatches: {report['guid_mismatch']}")
    print(f"missing extracted: {report['missing_extracted']}")
    # verify every chenfengPkg reference resolves
    refs = set()
    for root, _, files in os.walk(os.path.join(BASE, "Mu-Silicium/Platforms/Xiaomi/chenfengPkg")):
        for fn in files:
            txt = open(os.path.join(root, fn), errors="ignore").read()
            refs |= set(re.findall(r"Binaries/chenfeng/([A-Za-z0-9_/.\-]+)", txt))
    unresolved = [r for r in sorted(refs) if not os.path.exists(os.path.join(CHENFENG, r))]
    print(f"chenfengPkg references: {len(refs)}, unresolved: {unresolved}")
    json.dump(report, open(os.path.join(BASE, "chenfeng/binaries-chenfeng-report.json"), "w"), indent=1)
    nfiles = sum(len(fs) for _, _, fs in os.walk(CHENFENG))
    print(f"Binaries/chenfeng total files: {nfiles}")
    if report["guid_mismatch"] or report["missing_extracted"] or unresolved:
        sys.exit(1)

if __name__ == "__main__":
    main()
