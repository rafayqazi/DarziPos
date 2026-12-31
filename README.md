# DarziPOS

DarziPOS is an offline-first Flutter app for tailoring shops.

## Available workflows

- Customer records, measurements, orders, payments, order status and partial
  delivery are stored in the local Drift database.
- Karigar assignments and payouts post completed work expenses to Khata.
- Inventory tracks stock quantities and warns when an item is at its low-stock
  threshold.
- Settings can create and share a versioned ZIP backup or restore a validated
  backup. Khata can share a monthly workbook, and order receipts can be shared
  as PDFs.
- Bluetooth thermal printing and measurement photo/voice capture are not wired
  up yet; the UI reports these device-specific actions as unavailable.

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
