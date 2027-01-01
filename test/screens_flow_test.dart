import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';

import 'package:darzipos/app.dart';
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';
import 'package:darzipos/core/security/pin_lock_service.dart';

void main() {
  testWidgets('onboarding screens lead back to the dashboard', (tester) async {
    _setPhoneViewport(tester);
    final database = await _pumpApp(tester, onboardingDone: false);
    expect(find.text('Login & Dukaan Kholein'), findsOneWidget);
    await tester.tap(find.text('Signup'));
    await tester.pumpAndSettle();

    final signupFields = find.byType(TextFormField);
    await tester.enterText(signupFields.at(0), 'Al-Madina Tailors');
    await tester.enterText(signupFields.at(1), 'Abdul Rafay');
    await tester.enterText(signupFields.at(2), '3001234567');
    await tester.enterText(signupFields.at(3), 'tailor123');
    await tester.enterText(signupFields.at(4), 'tailor123');
    await tester.ensureVisible(find.text('Account Banayein & Shuru Karein'));
    await tester.tap(find.text('Account Banayein & Shuru Karein'));
    await tester.pumpAndSettle();
    expect(
      (await database.select(database.shopSettings).getSingle())
          .authPasswordHash,
      isNotNull,
    );
    expect(find.text('Select Your Language / Zuban Chunein'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Shop Setup'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.enterText(find.byType(TextFormField).at(0), 'Test Tailors');
    await tester.enterText(find.byType(TextFormField).at(1), 'Abdul Rafay');
    await tester.enterText(find.byType(TextFormField).at(2), '3001234567');
    await tester.ensureVisible(find.text('Start Using DarziPOS'));
    await tester.tap(find.text('Start Using DarziPOS'));
    await tester.pumpAndSettle();
    expect(find.text('Test Tailors'), findsOneWidget);
    expect(
      (await database.select(database.shopSettings).getSingle())
          .authPasswordHash,
      isNotNull,
    );
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings & Backup'), findsOneWidget);

    await tester.dragUntilVisible(
      find.text('Quick App PIN'),
      find.byType(Scrollable).first,
      const Offset(0, -360),
    );
    await tester.tap(find.byType(SwitchListTile).at(1));
    await tester.pumpAndSettle();
    final pinFields = find.byType(TextField);
    await tester.enterText(pinFields.at(0), '7391');
    await tester.enterText(pinFields.at(1), '7391');
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Save PIN'))
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.text('Save PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Set 4-digit PIN'), findsNothing);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    expect(tester.takeException(), isNull);
    expect(
      (await database.select(database.shopSettings).getSingle()).appPinHash,
      isNotNull,
    );

    GoRouter.of(tester.element(find.text('Quick App PIN'))).go('/home');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Lock App'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Shop PIN Lagayein'), findsOneWidget);

    for (final digit in '0000'.split('')) {
      await tester.tap(find.text(digit).last);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('Incorrect PIN. Try again.'), findsOneWidget);

    for (final digit in '7391'.split('')) {
      await tester.tap(find.text(digit).last);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('Test Tailors'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Login & Dukaan Kholein'), findsOneWidget);
    expect(find.text('Your store'), findsOneWidget);
    expect(find.text('Test Tailors'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('measurement and receipt screens are reachable', (tester) async {
    _setPhoneViewport(tester);
    final database = await _pumpApp(tester, seedCustomer: true);

    await tester.ensureVisible(find.text('Take Naap'));
    await tester.tap(find.text('Take Naap'));
    await tester.pumpAndSettle();
    expect(find.text('Take Measurement (Naap)'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.enterText(find.byType(TextField).at(1), '40.5');
    await tester.tap(find.text('Save Measurement'));
    await tester.pumpAndSettle();
    expect(
      await database.select(database.customerMeasurements).get(),
      hasLength(1),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('local login shows the saved store and checks its password', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    await _pumpApp(tester, accountPasswordHash: 'test-password-hash');

    expect(find.text('Login & Dukaan Kholein'), findsOneWidget);
    expect(find.text('Your store'), findsOneWidget);
    expect(find.text('Existing Tailors'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'incorrect1');
    await tester.tap(find.text('Login & Dukaan Kholein'));
    await tester.pumpAndSettle();
    expect(find.text('Shop name or password is incorrect.'), findsOneWidget);

    await tester.enterText(fields.at(0), 'correct1');
    await tester.tap(find.text('Login & Dukaan Kholein'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Existing Tailors'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('store deletion requires password and clears local data', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await _pumpApp(
      tester,
      database: database,
      accountPasswordHash: 'test-password-hash',
      repository: _MemoryAppRepository(database),
    );
    await AppRepository(database)
        .createCustomer(const CustomerDraft(fullName: 'Customer to delete'));

    expect(find.text('Existing Tailors'), findsOneWidget);
    await tester.tap(find.text('Delete store & all data'));
    await tester.pumpAndSettle();
    final deletionPasswordField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(deletionPasswordField, 'wrong-password');
    await tester.pump();
    expect(
      tester.widget<TextField>(deletionPasswordField).controller?.text,
      'wrong-password',
    );
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Delete permanently'),
          )
          .onPressed,
      isNotNull,
    );
    await tester.tap(find.text('Delete permanently'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(
      find.text('Incorrect password. Store data was not deleted.'),
      findsOneWidget,
    );
    expect(await database.select(database.customers).get(), hasLength(1));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete store & all data'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'correct1',
    );
    await tester.pump();
    await tester.tap(find.text('Delete permanently'));
    await tester.pumpAndSettle();
    expect(find.text('Store and all its data were deleted.'), findsOneWidget);
    expect(await database.select(database.customers).get(), isEmpty);
    final settings = await database.select(database.shopSettings).getSingle();
    expect(settings.authPasswordHash, isNull);
    expect(settings.onboardingDone, isFalse);
    expect(find.text('Signup'), findsOneWidget);
    expect(find.text('Delete store & all data'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('inventory adds stock and shows low-stock alerts', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    final database = await _pumpApp(tester);

    await tester.drag(find.byType(ListView).first, const Offset(0, -320));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Inventory'));
    await tester.pumpAndSettle();
    expect(find.text('Inventory & Supplies'), findsOneWidget);

    await tester.tap(find.text('Add Stock Item'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Buttons');
    await tester.enterText(fields.at(1), '2');
    await tester.enterText(fields.at(2), 'piece');
    await tester.enterText(fields.at(3), '5');
    await tester.enterText(fields.at(4), '8');
    await tester.enterText(fields.at(5), '4');
    await tester.tap(find.text('Save Item'));
    await tester.pumpAndSettle();

    expect(
      find.text('1 item at or below the low-stock threshold.'),
      findsOneWidget,
    );
    expect(await database.select(database.inventoryItems).get(), hasLength(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('karigar staff can be added from the Karigar tab', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    final database = await _pumpApp(tester);
    await tester.tap(find.byType(NavigationDestination).at(3));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Karigar'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Ustad Test');
    await tester.enterText(fields.at(1), '03001234567');
    await tester.enterText(fields.at(2), '450');
    await tester.tap(find.text('Save Karigar'));
    await tester.pumpAndSettle();

    expect(find.text('Ustad Test'), findsOneWidget);
    expect(
      (await database.select(database.karigars).get())
          .single
          .defaultRatePerSuit,
      450,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('customer, karigar, khata, and orders tabs render on phone', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    await _pumpApp(tester);

    for (final (index, title) in [
      (1, 'Customers'),
      (3, 'Active Karigars & Piece-Rates'),
      (4, 'Net Profit'),
      (2, 'Orders'),
    ]) {
      await tester.tap(find.byType(NavigationDestination).at(index));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(title), findsWidgets);
      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow while showing $title',
      );
    }
  });
}

Future<AppDatabase> _pumpApp(
  WidgetTester tester, {
  bool onboardingDone = true,
  bool seedCustomer = false,
  String? accountPasswordHash,
  AppDatabase? database,
  AppRepository? repository,
}) async {
  final appDatabase = database ?? AppDatabase(NativeDatabase.memory());
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    if (database == null) await appDatabase.close();
  });
  Customer? seededCustomer;
  await appDatabase.select(appDatabase.shopSettings).get();
  if (onboardingDone) {
    await (appDatabase.update(appDatabase.shopSettings)
          ..where((row) => row.isDeleted.equals(false)))
        .write(const ShopSettingsCompanion(onboardingDone: Value(true)));
  }
  if (accountPasswordHash != null) {
    await (appDatabase.update(
      appDatabase.shopSettings,
    )..where((row) => row.isDeleted.equals(false))).write(
      ShopSettingsCompanion(
        shopName: const Value('Existing Tailors'),
        authPasswordHash: Value(accountPasswordHash),
      ),
    );
  }
  if (seedCustomer) {
    final customerId = await AppRepository(appDatabase)
        .createCustomer(const CustomerDraft(fullName: 'Measurement Test'));
    seededCustomer = await (appDatabase.select(
      appDatabase.customers,
    )..where((row) => row.id.equals(customerId))).getSingle();
  }
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWith((ref) => appDatabase),
        appRepositoryProvider.overrideWith(
          (ref) => repository ?? AppRepository(appDatabase),
        ),
        passwordVerifierProvider.overrideWithValue(
          (password, _) async => password == 'correct1',
        ),
        customersProvider.overrideWith(
          (ref) => Stream.value(
            seededCustomer == null
                ? const <CustomerSummary>[]
                : [CustomerSummary(customer: seededCustomer, balanceDue: 0)],
          ),
        ),
        ordersProvider.overrideWith(
          (ref) => Stream.value(const <OrderRecord>[]),
        ),
      ],
      child: const DarziPosApp(),
    ),
  );
  await tester.pumpAndSettle();
  return appDatabase;
}

class _MemoryAppRepository extends AppRepository {
  _MemoryAppRepository(super.db);

  @override
  Future<void> deleteStoreData({Directory? documentsDirectory}) =>
      db.clearStoreData();
}

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
