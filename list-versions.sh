#!/usr/bin/env bash
# Adds the version of every APK in repo/ to its metadata file, for the published copy only.
# Without that list, fdroid update leaves out the changelogs.
set -euo pipefail
cd "$(dirname "$0")"
aapt2=$(ls "$ANDROID_HOME"/build-tools/*/aapt2 | sort -V | tail -1)
for meta in metadata/*.yml; do
  app=$(basename "$meta" .yml)
  grep -q '^Builds:' "$meta" && continue
  ls "repo/${app}"_*.apk > /dev/null 2>&1 || continue
  echo "Builds:" >> "$meta"
  for apk in $(ls "repo/${app}"_*.apk | sort -V); do
    "$aapt2" dump badging "$apk" | sed -n "s/^package:.* versionCode='\([0-9]*\)' versionName='\([^']*\)'.*/  - versionName: '\2'\n    versionCode: \1/p" >> "$meta"
  done
done
