# DarziPOS Agent Skills

Read [darzipos_agent_spec.md](./darzipos_agent_spec.md) for product requirements
and [structure.md](./structure.md) for the current implementation map before
changing app behavior.

## Working in this repository

- Keep the app offline-first. Persist business data in Drift and captured media
  in the app documents directory; do not add cloud APIs or network-backed data
  access.
- Keep widgets focused on presentation and interaction. Put business rules and
  database reads/writes in `AppRepository` or a focused service under
  `lib/core/`.
- Use the existing Riverpod providers and GoRouter routes. Preserve the five
  persistent bottom-navigation branches.
- Generate identifiers client-side and use soft deletes for user records.
  Update `updatedAt` whenever a stored record changes.
- Keep database writes that must agree (for example, a measurement and its
  attachment records) in one Drift transaction.
- Store media paths relative to the app documents directory so ZIP backups can
  restore them on another device.
- Surface plugin, permission, storage, and printer errors to the user. Do not
  silently claim that an unavailable device action succeeded.
- Follow existing formatting and widget patterns. Keep translations, tests,
  and documentation in sync when behavior changes.

## Verification

Run the smallest relevant checks while iterating, then run the full checks
before handing off:

```powershell
dart format lib\path\to\changed_file.dart test\path\to\changed_test.dart
flutter test
flutter analyze
```

## Build policy

- Do not build an APK as a routine check; APK builds can be slow.
- Use targeted tests and `flutter analyze` during development. Use `flutter
  run` when an on-device debug check is needed.
- Build an APK only when the user requests an installable artifact/release or
  an Android/native integration change needs build verification. State why the
  build is needed.

If a database table or column changes, update the Drift schema version and
migration, regenerate the generated database code with
`dart run build_runner build --delete-conflicting-outputs`, and test both
creation and migration paths. Never hand-edit `app_database.g.dart`.

## Current implementation boundaries

- Local measurement images are compressed to JPEG and voice notes are saved as
  M4A in the app documents `media/` directory.
- Customer call and WhatsApp actions hand off to installed phone/messaging
  apps; they do not send messages themselves.
- PDF receipts, QR previews, Excel export, and local ZIP backup/restore are
  implemented.
- Bluetooth printer discovery/printing, QR scanning, biometric unlock, and
  order-level family bundles/add-ons are not yet implemented. Keep these
  clearly unavailable until their complete device and persistence flows exist.
