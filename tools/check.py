#!/usr/bin/env python3
"""Checks every zip in dist/ the way the launcher's website will read it (ForeverCoreLauncher web/app/community.py):
forward-slash relative paths, the expected top folders, the main folder's TOC listing interface 16001."""
import re
import sys
import zipfile
from pathlib import Path

EXPECTED = {
    "ForeverBots": ["ForeverBots", "ForeverBotsLang"],
    "ForeverBotsPanel": ["ForeverBotsPanel"],
    "ForeverDots": ["ForeverDots"],
    "ForeverCombatNameplates": ["ForeverCombatNameplates"],
    "ForeverGMPanel": ["ForeverGMPanel"],
}


def check(path: Path) -> list[str]:
    name = path.name.split("-", 1)[0]
    errors = []
    with zipfile.ZipFile(path) as z:
        names = z.namelist()
        for n in names:
            if "\\" in n or n.startswith("/") or ".." in n.split("/"):
                errors.append(f"unsafe path {n!r}")
        tops = []
        for n in names:
            if n.split("/")[0] not in tops:
                tops.append(n.split("/")[0])
        if tops != EXPECTED.get(name):
            errors.append(f"top folders {tops}, want {EXPECTED.get(name)}")
        for folder in tops:
            toc = f"{folder}/{folder}.toc"
            if toc not in names:
                errors.append(f"no {toc}")
                continue
            interface = re.search(r"^## Interface:\s*(.+)$", z.read(toc).decode("utf-8", "replace"), re.M)
            if not interface or "16001" not in re.findall(r"\d+", interface.group(1)):
                errors.append(f"{toc} does not list interface 16001")
            if f"{folder}/COPYING" not in names:
                errors.append(f"no {folder}/COPYING")
    return errors


def main() -> int:
    zips = sorted(Path(sys.argv[1] if len(sys.argv) > 1 else "dist").glob("*.zip"))
    seen = {z.name.split("-", 1)[0] for z in zips}
    failed = [f"missing zip for {n}" for n in EXPECTED if n not in seen]
    for z in zips:
        failed += [f"{z.name}: {e}" for e in check(z)]
    for f in failed:
        print("FAIL:", f)
    print(f"{len(zips)} zips checked, {len(failed)} problems")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
