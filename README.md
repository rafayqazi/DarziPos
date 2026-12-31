# DarziPOS

DarziPOS is an offline-first Flutter app for tailoring shops.

## Available workflows

- Customer records, measurements, orders, payments, order status, and partial
  delivery are stored in the local Drift database.
- Measurement photos are compressed and saved locally; voice notes are
  recorded as M4A. Both are included in local ZIP backups.
- Customer call and WhatsApp buttons open the corresponding installed app.
- Karigar assignments and payouts post expenses to Khata. Inventory tracks
  stock and warns when an item reaches its low-stock threshold.
- Settings can create/share a versioned ZIP backup or restore a validated
  backup. Khata can share a monthly workbook; order receipts can be shared as
  PDFs and include a QR code.

## Current limitations

- Bluetooth printer MAC/paper settings can be saved, but discovery and thermal
  printing are not connected.
- Family-bulk order entry, order add-ons, QR scanning, and biometric unlock are
  not available yet.
- Locale selection and RTL support exist, but some feature-screen labels are
  still hard-coded and not yet translated.

## Developer guides

- [skills.md](./skills.md): repository-specific instructions for coding agents.
- [structure.md](./structure.md): source tree, app data flow, and module links.
- [darzipos_agent_spec.md](./darzipos_agent_spec.md): complete product and
  milestone specification.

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
