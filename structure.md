# DarziPOS Structure

## Entry points and app setup

- `lib/main.dart` starts Flutter and creates the Riverpod `ProviderScope`.
- `lib/app.dart` builds `MaterialApp.router`, applies the active locale, and
  registers Flutter localization delegates and the app theme.
- `lib/core/router/app_router.dart` owns onboarding redirects, feature routes,
  and the five persistent `StatefulShellRoute` tabs.

## Source tree

```text
lib/
  main.dart
  app.dart
  core/
    backup/
      excel_export_service.dart
      pdf_receipt_service.dart
      zip_backup_service.dart
    constants/
      app_constants.dart
      default_templates.dart
    database/
      app_database.dart
      app_database.g.dart          # Generated; do not edit by hand
      app_repository.dart
      tables/
        shop_settings_table.dart
        customers_table.dart
        measurement_templates_table.dart
        customer_measurements_table.dart
        media_attachments_table.dart
        orders_table.dart
        order_items_table.dart
        order_item_addons_table.dart
        inventory_items_table.dart
        payments_table.dart
        karigars_table.dart
        karigar_assignments_table.dart
        karigar_payouts_table.dart
        ledger_entries_table.dart
    localization/
      app_strings.dart
      en.dart
      roman_ur.dart
      ur.dart
      locale_provider.dart
    media/
      local_media_service.dart
    router/
      app_router.dart
    security/
      pin_lock_service.dart
    theme/
      app_colors.dart
      app_theme.dart
      app_typography.dart
    utils/
      contact_launcher.dart
      formatters.dart
  features/
    customers/screens/customers_screen.dart
    dashboard/screens/home_dashboard_screen.dart
    inventory/screens/inventory_screen.dart
    karigar/screens/karigar_screen.dart
    khata/screens/
      khata_profit_screen.dart
      pin_unlock_screen.dart
    measurements/screens/take_measurement_screen.dart
    onboarding/screens/
      language_selection_screen.dart
      quick_shop_setup_screen.dart
    orders/screens/
      new_order_screen.dart
      orders_screen.dart
      print_slip_screen.dart
    settings/screens/settings_screen.dart
  shared/widgets/
    screen_components.dart
test/
  app_repository_test.dart
  contact_launcher_test.dart
  database_test.dart
  excel_export_service_test.dart
  pdf_receipt_service_test.dart
  screens_flow_test.dart
  widget_test.dart
  zip_backup_service_test.dart
```

`darzipos_agent_spec.md` is the intended full product plan; the tree above
describes files currently present, not every planned folder or feature.

## Data flow

```text
Screen / shared widget
    -> Riverpod provider in app_repository.dart
    -> AppRepository (business rules and transactions)
    -> AppDatabase / Drift tables
    -> SQLite file in the app documents directory
```

Screens watch database-backed providers for live updates and call repository
methods for writes. Keep SQL/Drift expressions and domain calculations out of
widgets. The database creates the default shop settings and built-in
measurement templates on first creation.

### Important write flows

- Saving a measurement creates its profile and attachment metadata together in
  one transaction. Image/audio file contents live under app-documents `media/`;
  Drift stores portable relative paths.
- Creating an order writes the order, its items, optional advance payment, and
  corresponding income entry, then advances the next order number.
- Recording a later payment updates the order balance and adds its payment and
  income entry together.
- Paying completed karigar work records the payout, links assignments to it,
  and adds the corresponding expense entry.
- Backup checkpoints the SQLite database and packages it with `media/`.
  Restore validates/extracts into a staging directory before swapping local
  files.

### Tables and relationships

`AppDatabase` registers 14 Drift tables:

- Shop configuration: `ShopSettings`.
- Customer records: `Customers`, `MeasurementTemplates`,
  `CustomerMeasurements`, and `MediaAttachments`.
- Orders and payments: `Orders`, `OrderItems`, `OrderItemAddons`, and
  `Payments`.
- Shop operations: `InventoryItems`, `Karigars`, `KarigarAssignments`, and
  `KarigarPayouts`.
- Accounts: `LedgerEntries`.

Order items belong to an order and customer; measurements belong to a customer
and template. Media rows point to a measurement, order item, or payment and
store relative paths. Payments and karigar payouts post ledger entries from
repository transactions. User-visible records use UUID text IDs and soft
deletion fields.

`app_database.g.dart` is generated from the Drift table declarations. If the
schema changes, increment the schema version, implement the migration, run
build_runner, and test upgrades as well as fresh database creation.

## Navigation

`app_router.dart` contains two onboarding routes and feature routes for new
orders, receipts, measurements, inventory, settings, and PIN unlock. The
indexed-stack shell preserves these five tab branches:

1. `/home` — dashboard
2. `/customers` — customer directory
3. `/orders` — order list and detail sheet
4. `/karigar` — staff and work assignments
5. `/khata` — ledger and profit; the router redirects to `/khata/unlock` when
   the configured PIN has not been unlocked in the current app session

Additional routes are `/onboarding/language`, `/onboarding/shop-setup`,
`/orders/new`, `/orders/receipt`, `/measurements/new`, `/inventory`,
`/settings`, and `/khata/unlock`. They are pushed on top of the tab shell;
selecting a tab does not discard the other tab stacks.

## Core services

- `AppRepository`: database-backed settings, customer, measurement, order,
  payment, ledger, karigar, and inventory operations and Riverpod providers.
- `LocalMediaService`: camera/gallery image selection, JPEG compression,
  M4A recording, local relative paths, and media file cleanup.
- `PinLockService`: salted PBKDF2 PIN hashing and verification.
- `ZipBackupService`: checkpoints SQLite and bundles it with local media;
  restore validates the manifest and stages files before replacing app data.
- `PdfReceiptService` / `ExcelExportService`: local receipt and monthly report
  generation.
- `ContactLauncher`: external phone/WhatsApp URI handoff; it does not perform
  network requests on behalf of the app.

## Feature screens

- `onboarding`: language selection and initial shop profile/capacity setup.
- `dashboard`: delivery/capacity, receivables, active work, profit, and
  unclaimed-item summaries.
- `customers`: customer records, habit filters, inactive recall, and contact
  actions.
- `measurements`: template-based Naap entry, fitting/design choices, copy-old
  flow, and local media attachments.
- `orders`: order entry, due-date capacity check, status updates, partial
  delivery, payment recording, and receipt preview.
- `karigar`: staff, assignments, and payouts.
- `inventory`: local stock records and low-stock indicators.
- `khata`: income/expense ledger and monthly export.
- `settings`: shop defaults, privacy PIN, printer settings, and backup/restore.

Feature screens currently use some hard-coded labels. The locale provider and
RTL Urdu locale are present, but translating all screen copy remains separate
work.
