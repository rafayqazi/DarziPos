# DarziPOS

DarziPOS is an offline-first Flutter app for tailoring shops.

## Run locally

```powershell
flutter pub get
flutter run
```

## Build an Android APK

GitHub Actions builds the Android APK on pushes to `main` and pull requests.
To start a build manually, open **Actions → Android APK → Run workflow**.
When the workflow finishes, download the `darzipos-apk` artifact from that run.

The current Android release configuration uses the debug signing key, so this
APK is for testing and sideloading, not a Play Store release.
