import 'package:material_ui/material_ui.dart';

abstract final class AppTypography {
  static const tabularNumbers = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static TextTheme textTheme(ColorScheme colors) {
    return ThemeData(colorScheme: colors, useMaterial3: true).textTheme.apply(
      bodyColor: const Color(0xFF18231D),
      displayColor: const Color(0xFF18231D),
    );
  }
}
