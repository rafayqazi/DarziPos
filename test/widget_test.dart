import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:drift/native.dart';

import 'package:darzipos/app.dart';
import 'package:darzipos/core/database/app_database.dart';
import 'package:darzipos/core/database/app_repository.dart';

void main() {
  testWidgets('opens the localized five-tab app shell', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1));
      await database.close();
    });
    final repository = AppRepository(database);
    await repository.ensureShopSettings();
    await repository.saveShopProfile(
      shopName: 'Test Tailors',
      ownerName: 'Test Owner',
      phone: '03001234567',
      address: '',
      city: 'Lahore',
    );
    await repository.createCustomer(
      const CustomerDraft(fullName: 'Test Customer', phone: '03001234567'),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWith((ref) => database)],
        child: const DarziPosApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Al-Madina Tailors'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('New Order'));
    await tester.pumpAndSettle();
    expect(find.text('Save & Print Slip'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'New Order layout');

    await tester.tap(find.text('Save & Print Slip'));
    await tester.pumpAndSettle();
    expect(find.text('Print Slip & WhatsApp Receipt'), findsOneWidget);
    expect(find.text('Test Customer'), findsOneWidget);
    expect(find.text('#104'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'Receipt layout');

    await tester.tap(find.byTooltip('Close receipt preview'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'Receipt close');
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    expect(find.text('Orders'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
