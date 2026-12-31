import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/locale_provider.dart';
import '../../../core/theme/app_colors.dart';

class LanguageSelectionScreen extends ConsumerWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLocale = ref.watch(localeProvider);
    final languages = [
      (
        locale: const Locale('en', 'PK'),
        title: 'Roman Urdu (Asaan)',
        detail: 'Maslan: Naya Order, Naap, Udhaar',
        avatar: 'Aa',
      ),
      (
        locale: const Locale('ur'),
        title: 'اردو (Urdu)',
        detail: 'اردو زبان میں مکمل سہولت (RTL)',
        avatar: 'ا',
      ),
      (
        locale: const Locale('en'),
        title: 'English',
        detail: 'Standard English labels & reports',
        avatar: 'EN',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Step 1 of 2',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        const Spacer(),
                        const Icon(Icons.language, color: AppColors.primary),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(
                      value: 0.5,
                      color: AppColors.primary,
                      backgroundColor: AppColors.primarySoft,
                      borderRadius: BorderRadius.all(Radius.circular(99)),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.content_cut,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'DarziPOS',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Select Your Language / Zuban Chunein',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Pick the language that feels easiest for your daily shop work.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: const Color(0xFF657168)),
                    ),
                    const SizedBox(height: 28),
                    for (final language in languages) ...[
                      _LanguageOption(
                        title: language.title,
                        detail: language.detail,
                        avatar: language.avatar,
                        selected: selectedLocale == language.locale,
                        onTap: () async {
                          try {
                            await ref
                                .read(localeProvider.notifier)
                                .setLocale(language.locale);
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Could not save language setting: $error',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: () => context.push('/onboarding/shop-setup'),
                        iconAlignment: IconAlignment.end,
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Continue'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '100% offline · Your shop data stays on this device',
                      style: TextStyle(color: Color(0xFF77837A), fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.detail,
    required this.avatar,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String detail;
  final String avatar;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primarySoft : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? Colors.white : const Color(0xFFF3F5F4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  avatar,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: selected
                        ? AppColors.primary
                        : const Color(0xFF657168),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(detail, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected ? AppColors.primary : const Color(0xFF9AA59E),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
