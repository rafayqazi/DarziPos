import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:darzipos/app.dart';

void main() {
  testWidgets('opens the localized five-tab app shell', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: DarziPosApp()));
    await tester.pumpAndSettle();

    expect(find.text('Al-Madina Tailors'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('New Order'));
    await tester.pumpAndSettle();
    expect(find.text('Save & Print Slip'), findsOneWidget);

    await tester.tap(find.text('Save & Print Slip'));
    await tester.pumpAndSettle();
    expect(find.text('Print Slip & WhatsApp Receipt'), findsOneWidget);

    await tester.tap(find.byTooltip('Close receipt preview'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(NavigationDestination).at(2));
    await tester.pumpAndSettle();
    expect(find.text('Orders'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
