#!/usr/bin/env python3
"""Adds the version of every APK in repo/ to its metadata file, for the published copy only.

Without that list, fdroid update leaves out the changelogs.
"""
from pathlib import Path

from fdroidserver import common

for meta in sorted(Path("metadata").glob("*.yml")):
    text = meta.read_text()
    apks = [common.get_apk_id(str(apk)) for apk in Path("repo").glob(f"{meta.stem}_*.apk")]
    if not apks or "\nBuilds:" in text:
        continue
    lines = ["Builds:"]
    for app, code, name in sorted(apks, key=lambda apk: int(apk[1])):
        assert app == meta.stem and name, f"{meta.stem}: found {app} {name}"
        lines += [f"  - versionName: '{name}'", f"    versionCode: {code}"]
    print(meta.name, *lines, sep="\n")
    meta.write_text(text.rstrip("\n") + "\n" + "\n".join(lines) + "\n")
