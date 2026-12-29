# nocfer apps

An F-Droid repository for my Android apps. In F-Droid, open Settings > Repositories, tap + and add:

```
https://nocfer.github.io/fdroid/repo?fingerprint=83AAF0152D2424A4209AF6FA27CC2A93131422F952D66231911E8C99EF651312
```

## Publish an update

1. Add the signed APK as `repo/<application id>_<version code>.apk`.
2. Push to `main`. The workflow checks the APK's signature, signs the index and publishes it.

A new app also needs `metadata/<application id>.yml` with its `AllowedAPKSigningKeys`.

Texts and pictures for the listing are in `metadata/<application id>/<language>/`. For each update, add what's new as `changelogs/<version code>.txt`.
