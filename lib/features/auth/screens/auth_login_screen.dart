import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_repository.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/security/app_session.dart';
import '../../../core/security/pin_lock_service.dart';
import '../../../core/theme/app_colors.dart';

class AuthLoginScreen extends ConsumerStatefulWidget {
  const AuthLoginScreen({super.key});

  @override
  ConsumerState<AuthLoginScreen> createState() => _AuthLoginScreenState();
}

class _AuthLoginScreenState extends ConsumerState<AuthLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _signingIn = false;
  bool _deletingStore = false;

  @override
  void dispose() {
    _shopController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(shopSettingsProvider).value;
    final existingStore = settings != null && settings.authPasswordHash != null
        ? settings
        : null;
    final locale = ref.watch(localeProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _chooseLanguage,
                        icon: const Icon(Icons.translate, size: 18),
                        label: Text(
                          locale.languageCode == 'ur'
                              ? 'اردو'
                              : locale.countryCode == 'PK'
                              ? 'Roman Urdu'
                              : 'English',
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const _AuthBrand(),
                    const SizedBox(height: 28),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (existingStore == null) ...[
                              Text(
                                'Shop Name',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _shopController,
                                textCapitalization: TextCapitalization.words,
                                decoration: const InputDecoration(
                                  hintText: 'e.g. Al-Madina Tailors',
                                  prefixIcon: Icon(Icons.storefront_outlined),
                                ),
                                validator: (value) =>
                                    value == null || value.trim().isEmpty
                                    ? 'Enter your shop name'
                                    : null,
                              ),
                            ] else
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.storefront_outlined,
                                      color: AppColors.primary,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Your store',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                          Text(
                                            existingStore.shopName
                                                    .trim()
                                                    .isEmpty
                                                ? 'DarziPOS Store'
                                                : existingStore.shopName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Password',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _showRecoveryUnavailable,
                                  child: const Text('Password bhool gaye?'),
                                ),
                              ],
                            ),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _login(),
                              decoration: InputDecoration(
                                hintText: 'Apna password darj karein',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  tooltip: _obscurePassword
                                      ? 'Show password'
                                      : 'Hide password',
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                              validator: (value) =>
                                  value == null || value.isEmpty
                                  ? 'Enter your password'
                                  : null,
                            ),
                            const SizedBox(height: 20),
                            FilledButton.icon(
                              onPressed: _signingIn ? null : _login,
                              icon: const Icon(Icons.login),
                              label: Text(
                                _signingIn
                                    ? 'Checking…'
                                    : 'Login & Dukaan Kholein',
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (existingStore == null)
                              OutlinedButton.icon(
                                onPressed: () => context.go('/auth/signup'),
                                icon: const Icon(Icons.person_add_alt_1),
                                label: const Text('Signup'),
                              ),
                            if (settings?.appPinHash != null) ...[
                              const Divider(height: 28),
                              TextButton.icon(
                                onPressed: () => context.go('/auth/pin'),
                                icon: const Icon(Icons.pin_outlined),
                                label: const Text('Quick PIN se unlock karein'),
                              ),
                            ],
                            if (existingStore != null) ...[
                              const Divider(height: 20),
                              TextButton.icon(
                                onPressed: _deletingStore
                                    ? null
                                    : () => _deleteStore(
                                        shopName: existingStore.shopName,
                                        passwordHash:
                                            existingStore.authPasswordHash!,
                                      ),
                                icon: const Icon(Icons.delete_forever_outlined),
                                label: Text(
                                  _deletingStore
                                      ? 'Deleting store…'
                                      : 'Delete store & all data',
                                ),
                                style: TextButton.styleFrom(
                                  foregroundColor: Theme.of(context)
                                      .colorScheme
                                      .error,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const _LocalDataNote(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _signingIn = true);
    try {
      final settings = await ref
          .read(appRepositoryProvider)
          .ensureShopSettings();
      final hash = settings.authPasswordHash;
      final shopMatches =
          hash != null ||
          settings.shopName.trim().toLowerCase() ==
              _shopController.text.trim().toLowerCase();
      final passwordMatches =
          hash != null &&
          await ref
              .read(passwordVerifierProvider)
              .call(_passwordController.text, hash);

      if (!mounted) return;
      if (!shopMatches || !passwordMatches) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shop name or password is incorrect.')),
        );
        return;
      }
      ref.read(appSessionProvider.notifier).signIn();
      context.go(settings.onboardingDone ? '/home' : '/onboarding/language');
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not sign in: $error')));
      }
    } finally {
      if (mounted) setState(() => _signingIn = false);
    }
  }

  Future<void> _deleteStore({
    required String shopName,
    required String passwordHash,
  }) async {
    final password = await showDialog<String>(
      context: context,
      builder: (context) => _StoreDeletionDialog(shopName: shopName),
    );
    if (password == null || !mounted) return;

    setState(() => _deletingStore = true);
    try {
      if (!await ref
          .read(passwordVerifierProvider)
          .call(password, passwordHash)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Incorrect password. Store data was not deleted.'),
            ),
          );
        }
        return;
      }

      await ref.read(appRepositoryProvider).deleteStoreData();
      if (!mounted) return;
      ref.read(appSessionProvider.notifier).signOut();
      _shopController.clear();
      _passwordController.clear();
      context.go('/auth/login');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Store and all its data were deleted.')),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete store: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _deletingStore = false);
    }
  }

  void _showRecoveryUnavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Password recovery via OTP is not set up yet. Please keep your password safe.',
        ),
      ),
    );
  }

  Future<void> _chooseLanguage() async {
    final selected = ref.read(localeProvider);
    final locale = await showDialog<Locale>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Choose language'),
        children: [
          for (final option in [
            (locale: const Locale('en', 'PK'), label: 'Roman Urdu'),
            (locale: const Locale('ur'), label: 'اردو'),
            (locale: const Locale('en'), label: 'English'),
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, option.locale),
              child: Row(
                children: [
                  Icon(
                    selected == option.locale
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Text(option.label),
                ],
              ),
            ),
        ],
      ),
    );
    if (locale == null || !mounted) return;
    try {
      await ref.read(localeProvider.notifier).setLocale(locale);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save language setting: $error')),
        );
      }
    }
  }
}

class _StoreDeletionDialog extends StatefulWidget {
  const _StoreDeletionDialog({required this.shopName});

  final String shopName;

  @override
  State<_StoreDeletionDialog> createState() => _StoreDeletionDialogState();
}

class _StoreDeletionDialogState extends State<_StoreDeletionDialog> {
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Delete ${widget.shopName.isEmpty ? 'this store' : widget.shopName}?',
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This permanently deletes all customers, orders, settings, '
            'and attached photos or audio. This cannot be undone.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _passwordController,
            obscureText: true,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Account password',
              prefixIcon: Icon(Icons.lock_outline),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _passwordController,
          builder: (context, value, _) => FilledButton(
            onPressed: value.text.isEmpty
                ? null
                : () => Navigator.pop(context, value.text),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete permanently'),
          ),
        ),
      ],
    );
  }
}

class _AuthBrand extends StatelessWidget {
  const _AuthBrand();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.content_cut, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 14),
        Text(
          'DarziPOS',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          'Apni dukaan ab digital chalayein — online ya offline',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: const Color(0xFF475569)),
        ),
      ],
    );
  }
}

class _LocalDataNote extends StatelessWidget {
  const _LocalDataNote();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.verified_user_outlined, color: AppColors.primary, size: 18),
        SizedBox(width: 6),
        Flexible(
          child: Text(
            'Aapka account aur data is device par mehfooz rehta hai',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF475569), fontSize: 12),
          ),
        ),
      ],
    );
  }
}
