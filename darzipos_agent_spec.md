# DarziPOS — Complete AI Coding Agent Specification (100% Offline-First Flutter)

> **Instructions for AI Agent:** Read this entire specification before writing any code. Build **DarziPOS** milestone by milestone in the exact order defined in Section 7. Do **not** skip ahead, do **not** add backend/cloud calls yet (the app must run 100% offline), and always run verification commands before moving to the next milestone.

---

## 1. Project Overview & Goals
- **App Name:** `DarziPOS`
- **Target Users:** Pakistani tailoring shops (gents & ladies tailors, boutiques, master tailors, karigars).
- **Primary Goal:** Replace paper measurement registers, loose cutting tags, and manual udhaar diaries with a fast, offline-first Flutter mobile app that works seamlessly with **zero internet** inside basement shops and crowded markets.
- **Languages:** **Roman Urdu** (default), **Urdu (`ur`, RTL)**, and **English (`en`)**.
- **Currency:** `PKR` (`Rs.`) by default (configurable in Settings).
- **Visual Source of Truth:** Match the attached **Google Stitch** designs closely while keeping all components clean, reusable, and accessible with large touch targets for budget Android phones.

---

## 2. Design System Tokens

| Token | Value | Usage |
| :--- | :--- | :--- |
| Primary Brand | `#0F5132` (Deep Emerald Green) | App bars, primary buttons, active tab, Profit hero card |
| Primary Light / Soft | `#E8F3EE` | Selected chips, subtle badges |
| Accent / Warning | `#D97706` (Warm Amber/Gold) | Urgent badges, pending dues, CTAs |
| Background Canvas | `#F8FAF9` (Soft Off-White) | Scaffold background |
| Card Surface | `#FFFFFF` | Cards, bottom sheets, modals |
| Card Border | `#E5E7EB` | 1px subtle border (prefer flat border over heavy shadows) |
| Border Radius | `16.0` (cards), `12.0` (inputs/buttons), `999.0` (pills/chips) | Consistent geometry |
| Typography | `Inter` / `Plus Jakarta Sans` (Urdu fallback: `Noto Nastaliq Urdu` / system Urdu) | Use `FontFeature.tabularFigures()` for all PKR amounts & measurements |
| Danger / Alert | `#DC2626` | Overdue orders, Alteration status, Delete Account |

### Order Status Colors
| Status Key | Color Hex | Label (Roman Urdu / EN) |
| :--- | :--- | :--- |
| `pending` | `#64748B` | Pending |
| `cutting` | `#2563EB` | Cutting |
| `stitching` | `#7C3AED` | Stitching |
| `trial` | `#D97706` | Trial |
| `ready` | `#16A34A` | Ready |
| `alteration` | `#DC2626` | Alteration |
| `delivered` | `#0D9488` | Delivered |
| `cancelled` | `#9CA3AF` | Cancelled |

---

## 3. Tech Stack & Packages

```bash
# Project creation
flutter create darzipos
cd darzipos

# State management & routing
flutter pub add flutter_riverpod go_router

# Local offline database (Drift SQLite)
flutter pub add drift sqlite3_flutter_libs path_provider path uuid intl

# Media, security & local backup
flutter pub add image_picker flutter_image_compress record flutter_secure_storage local_auth archive share_plus file_picker

# Printing, QR & exports
flutter pub add blue_thermal_printer esc_pos_utils_plus qr_flutter mobile_scanner pdf printing excel

# Dev dependencies
flutter pub add --dev drift_dev build_runner
```

---

## 4. Non-Negotiable Architecture Rules
1. **100% Offline-First:** Zero Firebase, zero Supabase, zero REST calls in this build. Every read/write goes straight to local **Drift (SQLite)** and local app document storage for media.
2. **Future Cloud-Sync Ready Schema:** Every single database table **MUST** include:
   - `id`: `TEXT PRIMARY KEY` (client-side **UUID v4** — never auto-increment ints)
   - `updatedAt`: `DateTime` (updated on every write)
   - `isDeleted`: `bool` default `false` (always use **soft deletes**; never hard-delete user rows)
3. **Clean Separation:** Zero raw SQL queries or business logic inside UI widgets. Flow: `Widget → Riverpod Provider/Notifier → Repository → Drift DAO/Database`.
4. **Navigation:** Use `go_router` with `StatefulShellRoute.indexedStack` for **5 persistent bottom tabs**:
   1. `Home` (Dashboard)
   2. `Customers`
   3. `Orders`
   4. `Karigar`
   5. `Khata` *(protected by optional Profit Privacy PIN)*
5. **Local Media Compression:** Always compress captured/picked images to JPEG (max width ~1080px, quality ~70%) before saving to app documents directory. Save voice notes as `.m4a`. Store **relative filenames** (not absolute paths) in DB so `.zip` backups restore cleanly across devices.
6. **RTL Support:** Wrap app with `flutter_localizations` so switching to Urdu (`ur`) flips layout to RTL cleanly.
7. **Error Handling:** Handle missing Bluetooth printers, denied camera/mic permissions, and corrupted backup files gracefully with clear user-facing SnackBars/dialogs.

---

## 5. Folder Structure (Feature-First)

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── default_templates.dart         # Pre-seeded Pakistani measurement templates
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   └── app_theme.dart
│   ├── router/
│   │   └── app_router.dart                # GoRouter + 5-tab StatefulShellRoute
│   ├── localization/
│   │   ├── app_strings.dart               # Abstract keys + helper extension
│   │   ├── en.dart
│   │   ├── ur.dart                        # RTL Urdu strings
│   │   ├── roman_ur.dart                  # Default Roman Urdu strings
│   │   └── locale_provider.dart
│   ├── database/
│   │   ├── app_database.dart              # Drift DB class, schemaVersion, seed data
│   │   ├── app_database.g.dart            # Generated by build_runner
│   │   ├── tables/
│   │   │   ├── shop_settings_table.dart
│   │   │   ├── customers_table.dart
│   │   │   ├── measurement_templates_table.dart
│   │   │   ├── customer_measurements_table.dart
│   │   │   ├── media_attachments_table.dart
│   │   │   ├── orders_table.dart
│   │   │   ├── order_items_table.dart
│   │   │   ├── order_item_addons_table.dart
│   │   │   ├── inventory_items_table.dart
│   │   │   ├── payments_table.dart
│   │   │   ├── karigars_table.dart
│   │   │   ├── karigar_assignments_table.dart
│   │   │   ├── karigar_payouts_table.dart
│   │   │   └── ledger_entries_table.dart
│   │   └── daos/                          # DAOs for dashboard, customers, orders, karigar, khata
│   ├── security/
│   │   └── pin_lock_service.dart          # 4-digit PIN + biometric lock for Khata/Profit
│   ├── printing/
│   │   ├── thermal_slip_builder.dart      # 58mm/80mm ESC/POS customer slip + QR
│   │   └── cutting_tag_builder.dart       # Short fabric bundle cutting tag
│   ├── backup/
│   │   ├── zip_backup_service.dart        # Export/restore DB + media folder as .zip
│   │   ├── pdf_receipt_service.dart       # Shareable PDF slip for WhatsApp
│   │   └── excel_export_service.dart      # Monthly khata & orders .xlsx export
│   └── utils/
│       ├── fabric_calculator.dart         # Gaz/Meter estimate helper
│       ├── whatsapp_helper.dart           # Pre-filled WhatsApp launch intents
│       └── formatters.dart                # PKR currency, dates, units (inch/cm)
├── shared/
│   └── widgets/
│       ├── kpi_card.dart
│       ├── status_chip.dart
│       ├── habit_badge.dart
│       ├── empty_state.dart
│       ├── voice_recorder_widget.dart
│       ├── image_picker_strip.dart
│       └── qr_tag_dialog.dart
└── features/
    ├── onboarding/      (providers/, screens/)
    ├── dashboard/       (data/, providers/, screens/)
    ├── customers/       (data/, providers/, screens/)
    ├── measurements/    (data/, providers/, screens/)
    ├── orders/          (data/, providers/, screens/)
    ├── karigar/         (data/, providers/, screens/)
    ├── inventory/       (data/, providers/, screens/)
    ├── khata/           (data/, providers/, screens/)
    └── settings/        (data/, providers/, screens/)
```

---

## 6. Local Database Schema (Drift / SQLite — 14 Tables)

All tables include `id` (UUID v4 text PK), `updatedAt` (DateTime), and `isDeleted` (bool default `false`).

1. **`shop_settings`**:
   - `shopName`, `ownerName`, `phone`, `address`, `city`, `language` (`roman_ur` / `ur` / `en`), `currency` (`PKR`), `unitDefault` (`inch` / `cm`), `dailySuitLimit` (`int`, default `15`), `profitPinHash` (`text?`), `pinEnabled` (`bool`), `printerMac` (`text?`), `printerPaperWidth` (`58` / `80`), `slipTerms` (`text`), `nextOrderNumber` (`int`), `nextCustomerNumber` (`int`), `onboardingDone` (`bool`), `lastBackupAt` (`DateTime?`).
2. **`customers`**:
   - `customCode` (`C-101`), `familyGroupId` (`text?`), `fullName`, `phone`, `address`, `homeVisitNotes` (`text?`), `habitTag` (`vip` / `normal` / `advance_only`), `gender` (`male` / `female` / `kids`), `lastOrderDate` (`DateTime?`), `notes` (`text?`).
3. **`measurement_templates`**:
   - `garmentName`, `gender`, `fieldsJson` (list of `{key, labelEn, labelUr, labelRoman, defaultUnit}`), `styleOptionsJson` (list of `{key, label, choices[]}`), `isBuiltIn` (`bool`).
   - **Pre-seed built-in templates:** Male Shalwar Kameez, Kurta, Waistcoat, Coat, Pant, Shirt, Jubba/Thobe, Ladies Suit.
4. **`customer_measurements`**:
   - `customerId` (FK), `templateId` (FK), `profileLabel` (e.g. `"Eid 2026 Slim Fit"`), `unit` (`inch` / `cm`), `valuesJson` (key-value map), `postureFlagsJson` (list of tags like `left_shoulder_down`, `right_shoulder_down`, `round_back`, `loose_belly`, `short_neck`), `designChoicesJson` (collar/ban/cuff/pocket/daman choices), `fabricGazEstimate` (`real?`), `isShrunk` (`bool`), `notes` (`text?`), `recordedAt` (`DateTime`).
5. **`media_attachments`**:
   - `measurementId` (`text?`), `orderItemId` (`text?`), `paymentId` (`text?`), `type` (`design_photo` / `register_photo` / `voice_note` / `payment_ss`), `relativePath` (`text`), `durationSec` (`int?`), `createdAt` (`DateTime`).
6. **`orders`**:
   - `orderNumber` (`#104`), `customerId` (FK), `orderType` (`single` / `family_bulk`), `bookingDate`, `trialDate` (`DateTime?`), `dueDate`, `isUrgent` (`bool`), `isHomePickup` (`bool`), `status` (`pending`→`delivered`), `subtotal`, `discount`, `totalAmount`, `paidAmount`, `balanceDue`, `notes`.
7. **`order_items`**:
   - `orderId` (FK), `customerId` (FK — supports family/shaadi bulk orders with different people inside one bill), `measurementId` (FK), `garmentName`, `quantity` (`int`), `unitPrice`, `fabricTagCode` (e.g. `#104-A`), `cutPieceStatus` (`none` / `returned` / `kept_in_shop`), `rackNumber` (`text?`, e.g. `Rack B • H14`), `itemStatus` (`pending` / `cutting` / `stitching` / `trial` / `ready` / `alteration` / `delivered` — enables **partial pickup**), `alterationNote` (`text?`), `readyAt` (`DateTime?` — powers **30+ day unclaimed alert**), `deliveredAt` (`DateTime?`), `specialNotes`.
8. **`order_item_addons`**:
   - `orderItemId` (FK), `inventoryItemId` (`text?`), `label` (`lace` / `buttons` / `piping` / `zip` / `other`), `qty`, `unitPrice`, `totalPrice`.
9. **`inventory_items`**:
   - `name`, `category` (`fabric` / `lace` / `button` / `zip` / `bukram` / `thread`), `stockQty`, `unit`, `costPrice`, `salePrice`, `lowStockThreshold`.
10. **`payments`**:
    - `orderId` (FK), `customerId` (FK), `amount`, `method` (`cash` / `jazzcash` / `easypaisa` / `raast` / `bank`), `type` (`advance` / `partial` / `final` / `refund`), `screenshotPath` (`text?`), `note`, `paidAt`.
11. **`karigars`**:
    - `name`, `phone`, `role` (`cutting` / `stitching` / `press` / `all`), `defaultRatePerSuit`, `isActive` (`bool`).
12. **`karigar_assignments`**:
    - `karigarId` (FK), `orderItemId` (FK), `workType`, `agreedRate`, `status` (`assigned` / `done`), `completedAt` (`DateTime?`), `payoutId` (`text?`).
13. **`karigar_payouts`**:
    - `karigarId` (FK), `suitsCount`, `grossAmount`, `advanceDeducted`, `netPaid`, `note`, `paidAt`.
14. **`ledger_entries`**:
    - `entryType` (`income` / `expense`), `category` (`order_payment` / `karigar_wage` / `karigar_advance` / `rent` / `bills` / `supplies` / `chai` / `transport` / `other`), `amount`, `note`, `entryDate`, `refId` (`text?` — links to payment or payout id).

---

## 7. Detailed Pakistani Domain Workflows (Must Implement)

1. **Desi Measurements (Naap):**
   - Male Shalwar Kameez / Kurta defaults: `Lambai`, `Teera`, `Bazu`, `Chaati`, `Kamar`, `Daman`, `Gala (Collar/Ban)`, `Cuff`, `Shalwar`, `Pancha`, `Aasan`, `Ghera`.
   - Include posture/fitting alert chips, visual design picker options (Collar: Ban/Half-Ban/Shirt; Pocket: Front/Side/Double; Daman: Round/Square; Fitting: Normal/Slim/Loose), **Copy Old Naap** (for family/repeat orders), **Register Photo**, and **Voice Note recorder**.
2. **Eid Daily Capacity Limiter:**
   - When selecting a `dueDate` on New Order, count active non-delivered suits already due that day. If count >= `dailySuitLimit`, show a clear Amber warning banner and suggest the next open date.
3. **Order Lifecycle & Partial Delivery:**
   - Order statuses: `Pending → Cutting → Stitching → Trial → Ready → Delivered` (+ `Alteration` loop with re-delivery notes).
   - Individual `order_items` track their own `itemStatus` so a customer can pick up 2 suits out of 4 today (partial pickup). Parent order auto-moves to `delivered` only when all items are delivered.
4. **Rack / Hanger & Unclaimed Tracker:**
   - Marking an item `ready` prompts optional **Rack/Hanger #** entry and stamps `readyAt`. Any item `ready` for **30+ days** appears in Home's **Unclaimed Suits** alert with a 1-tap WhatsApp reminder.
5. **Payments & Auto-Khata Posting:**
   - Recording a payment (`Cash`, `JazzCash`, `Easypaisa`, `Raast/Bank`) updates `orders.paidAmount`, `orders.balanceDue`, AND inserts a matching `income` row into `ledger_entries`.
   - Paying a karigar via `karigar_payouts` updates linked `karigar_assignments.payoutId` AND inserts a matching `expense` row (`karigar_wage`) into `ledger_entries`.
6. **Customer Habit Tag & Inactive Recall:**
   - Customers carry `vip`, `normal`, or `advance_only` tags.
   - Include a filter showing customers whose `lastOrderDate` is older than 180 days (for Eid/Winter WhatsApp recall).
7. **Thermal Printing (58mm/80mm) & QR Tag:**
   - **Customer Slip:** Shop header, phone, Order #, Delivery date, itemized garments, Total/Advance/Balance Due, QR code encoding order number (`DARZIPOS:#104`), and slip terms.
   - **Cutting Tag:** Compact tag with `#104-A`, Customer Name, short naap summary, fabric note, and QR code.
8. **Profit Privacy PIN:**
   - When enabled in Settings, opening the `Khata` tab or viewing Net Profit KPI on Home requires a 4-digit PIN or biometric auth.
9. **Local `.zip` Backup & Restore:**
   - Bundle the closed/checkpointed SQLite file + local media folder + `manifest.json` (with `schemaVersion` & timestamp) into a single `.zip` file shareable to WhatsApp/Drive/Files. Restore validates the manifest before replacing local data.

---

## 8. Milestone-by-Milestone Execution Plan

Execute **one milestone at a time**. Stop after each milestone, run checks, and summarize what was built before continuing.

### Milestone 1 — Core Foundation & Database
- Set up `core/theme`, `core/localization` (`roman_ur`, `ur`, `en`), `core/utils/formatters.dart`.
- Create all 14 Drift tables in `core/database/tables/` and `app_database.dart` with built-in template seeding.
- Run: `dart run build_runner build --delete-conflicting-outputs`.
- Create `app_router.dart` with 5-tab `StatefulShellRoute` placeholder screens.
- **Verify:** `flutter analyze` passes with 0 errors and app launches into 5-tab shell.

### Milestone 2 — Onboarding & Home Dashboard
- Build `features/onboarding/` (Language Picker → Shop Setup with daily suit limit).
- Build `features/dashboard/` (2×2 KPI cards, quick-action pills, Urgent & Due Today list, Eid capacity meter, Unclaimed 30+ day alert banner, local backup reminder badge).
- **Verify:** First-run onboarding persists to `shop_settings`, switches language/RTL immediately, and routes cleanly to Home.

### Milestone 3 — Customers & Measurements (Naap)
- Build `features/customers/` (directory, search by name/phone/code, habit tag badges, family group link, inactive recall filter, call/WhatsApp buttons).
- Build `features/measurements/` (Inch/cm toggle, desi templates, posture warning chips, visual style picker, fabric gaz/shrinkage fields, Copy Old Naap, compressed local photos, local voice note recording/playback).
- **Verify:** Measurements persist across app restart; voice notes and photos save and play/display offline.

### Milestone 4 — Orders, Payments, Printing & QR
- Build `features/orders/` (single & family bulk order creation, trial/due dates, Eid capacity warning, multi-item addons, advance payment with Cash/JazzCash/Easypaisa/Raast + screenshot, status pipeline with Trial & Alteration, partial pickup per item, Rack/Hanger #, QR scanner lookup).
- Build `core/printing/` (58mm/80mm thermal slip & cutting tag builders) and `core/backup/pdf_receipt_service.dart`.
- **Verify:** Creating an order auto-calculates totals/balance, inserts payment + ledger income row, and generates a valid PDF receipt.

### Milestone 5 — Karigar, Inventory, Khata & PIN Lock
- Build `features/karigar/` (staff CRUD, order-item assignment, advance tracking, weekly payout sheet → auto Khata expense).
- Build `features/inventory/` (add-on stock CRUD + low-stock alerts).
- Build `features/khata/` (month switcher, Net Profit hero card, category breakdown, daily ledger CRUD, overdue udhaar list) + `core/security/pin_lock_service.dart`.
- **Verify:** Paying a karigar marks suits paid and deducts from Khata profit; enabling PIN locks Khata & profit KPI.

### Milestone 6 — Settings, Local Backup & Export
- Build `features/settings/` (shop profile, slip terms, printer MAC pairing & test print, language/unit switch, PIN management, template editor).
- Build `core/backup/zip_backup_service.dart` and `core/backup/excel_export_service.dart`.
- **Verify:** Full backup → delete test record → restore `.zip` brings record & media back intact. Run final `flutter analyze` and test on a real Android device.

---

## 9. Definition of Done
- App works 100% in **Airplane Mode** with zero network errors.
- Zero raw SQL or business logic inside UI widgets.
- Switching `Roman Urdu` ↔ `Urdu (RTL)` ↔ `English` updates all visible text immediately.
- `flutter analyze` passes with zero errors.
- Local `.zip` backup and restore verified with both records and attached media.
