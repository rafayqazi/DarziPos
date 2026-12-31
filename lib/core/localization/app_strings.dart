import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'en.dart';
import 'roman_ur.dart';
import 'ur.dart';

class AppStrings {
  const AppStrings(this.locale);

  final Locale locale;

  static const supportedLocales = [
    Locale('en', 'PK'),
    Locale('ur'),
    Locale('en'),
  ];

  static const delegate = _AppStringsDelegate();

  static AppStrings of(BuildContext context) {
    final strings = Localizations.of<AppStrings>(context, AppStrings);
    assert(strings != null, 'AppStrings delegate is missing.');
    return strings!;
  }

  Map<String, String> get _values {
    if (locale.languageCode == 'en' && locale.countryCode == 'PK') {
      return romanUrStrings;
    }
    if (locale.languageCode == 'ur') {
      return urStrings;
    }
    return enStrings;
  }

  String _text(String key) => _values[key] ?? enStrings[key] ?? key;

  String get appName => _text('appName');
  String get home => _text('home');
  String get customers => _text('customers');
  String get orders => _text('orders');
  String get karigar => _text('karigar');
  String get khata => _text('khata');
  String get homeTitle => _text('homeTitle');
  String get customersTitle => _text('customersTitle');
  String get ordersTitle => _text('ordersTitle');
  String get karigarTitle => _text('karigarTitle');
  String get khataTitle => _text('khataTitle');
  String get foundationMessage => _text('foundationMessage');
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) {
    return locale.languageCode == 'en' || locale.languageCode == 'ur';
  }

  @override
  Future<AppStrings> load(Locale locale) {
    return SynchronousFuture(AppStrings(locale));
  }

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}
