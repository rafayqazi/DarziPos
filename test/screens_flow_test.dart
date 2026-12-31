import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:darzipos/app.dart';

void main() {
  testWidgets('onboarding screens lead back to the dashboard', (tester) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const ProviderScope(child: DarziPosApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings & Backup'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('App Language'));
    await tester.pumpAndSettle();
    expect(find.text('Select Your Language / Zuban Chunein'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Shop Setup'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Start Using DarziPOS'));
    await tester.pumpAndSettle();
    expect(find.text('Al-Madina Tailors'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('measurement and receipt screens are reachable', (tester) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const ProviderScope(child: DarziPosApp()));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Take Naap'));
    await tester.tap(find.text('Take Naap'));
    await tester.pumpAndSettle();
    expect(find.text('Take Measurement (Naap)'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Save Measurement'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('customer, karigar, khata, and orders tabs render on phone', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const ProviderScope(child: DarziPosApp()));
    await tester.pumpAndSettle();

    for (final (index, title) in [
      (1, 'Customers'),
      (3, 'Active Karigars & Piece-Rates'),
      (4, 'Net Profit'),
      (2, 'Orders'),
    ]) {
      await tester.tap(find.byType(NavigationDestination).at(index));
      await tester.pumpAndSettle();
      expect(find.text(title), findsWidgets);
      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow while showing $title',
      );
    }
  });
}

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
