import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_repository.dart';

class LocaleController extends Notifier<Locale> {
  @override
  Locale build() {
    final savedLanguage = ref.watch(shopSettingsProvider).value?.language;
    return switch (savedLanguage) {
      'ur' => const Locale('ur'),
      'en' => const Locale('en'),
      _ => const Locale('en', 'PK'),
    };
  }

  Future<void> setLocale(Locale locale) async {
    final language = locale.countryCode == 'PK'
        ? 'roman_ur'
        : locale.languageCode;
    await ref.read(appRepositoryProvider).setLanguage(language);
    state = locale;
  }
}

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);
