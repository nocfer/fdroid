# <img src="icon.png" width="40" alt=""> NF Lab

An F-Droid repository for my Android apps. In F-Droid, open Settings > Repositories, tap + and add:

```
https://nocfer.github.io/fdroid/repo?fingerprint=83AAF0152D2424A4209AF6FA27CC2A93131422F952D66231911E8C99EF651312
```

## Publish an update

Push a version tag such as `v0.8` in the app's own repository. Its release workflow calls [release-app.yml](.github/workflows/release-app.yml), which builds and signs the app, makes the GitHub release and adds the APK here. Then `publish.yml` checks the signature, signs the index and publishes it.

Texts and pictures for the listing are in `metadata/<application id>/<language>/`. Before the tag, add what's new as `changelogs/<version code>.txt`. The version code of 0.8 is 800, and of 2.0.1 it is 20001.

## Add an app

1. Here, add `metadata/<application id>.yml` with its `AllowedAPKSigningKeys`, and the listing.
2. In the app, read the version and the key from `APP_VERSION`, `APP_KEYSTORE`, `APP_KEY_ALIAS` and `APP_KEY_PASSWORD`.
3. In the app, add a release workflow that calls `release-app.yml`, and the secrets `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD` and `FDROID_DEPLOY_KEY` (a deploy key with write access to this repository).

## Logo

The robot is based on the Android robot, which is reproduced or modified from work created and shared by Google and used according to terms described in the [Creative Commons 3.0 Attribution License](https://creativecommons.org/licenses/by/3.0/).
