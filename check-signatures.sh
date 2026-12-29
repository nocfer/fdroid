#!/usr/bin/env bash
# Fails if an APK in repo/ is not signed with the key named in its metadata file.
# fdroid update does not check this. Phones refuse an update signed with another key.
set -euo pipefail
cd "$(dirname "$0")"
signer=$(ls "$ANDROID_HOME"/build-tools/*/apksigner | sort -V | tail -1)
for apk in repo/*.apk; do
  app=$(basename "$apk"); app=${app%_*}
  key=$(sed -n 's/^AllowedAPKSigningKeys: *//p' "metadata/$app.yml")
  [[ "$key" =~ ^[0-9a-f]{64}$ ]] || { echo "$app: no signing key in its metadata"; exit 1; }
  actual=$("$signer" verify --print-certs "$apk" | sed -n 's/.*certificate SHA-256 digest: //p' | sort -u)
  [[ "$actual" == "$key" ]] || { echo "$apk: signed with the wrong key"; exit 1; }
  echo "$apk: ok"
done
