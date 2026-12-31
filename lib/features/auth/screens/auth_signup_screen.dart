import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_repository.dart';
import '../../../core/security/app_session.dart';
import '../../../core/security/pin_lock_service.dart';
import '../../../core/theme/app_colors.dart';

class AuthSignupScreen extends ConsumerStatefulWidget {
  const AuthSignupScreen({super.key});

  @override
  ConsumerState<AuthSignupScreen> createState() => _AuthSignupScreenState();
}

class _AuthSignupScreenState extends ConsumerState<AuthSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopController = TextEditingController();
  final _ownerController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  String _city = 'Peshawar';
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _registering = false;

  static const _cities = [
    'Peshawar',
    'Lahore',
    'Karachi',
    'Islamabad',
    'Rawalpindi',
    'Multan',
    'Faisalabad',
    'Quetta',
  ];

  @override
  void dispose() {
    _shopController.dispose();
    _ownerController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        tooltip: 'Back to login',
                        onPressed: () => context.go('/auth/login'),
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.content_cut,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Naya Account Banayein',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Apni tailoring shop ko 1 minute mein register karein',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _field(
                              label: 'Shop Name',
                              controller: _shopController,
                              icon: Icons.storefront_outlined,
                              hint: 'e.g. Al-Madina Tailors',
                              capitalization: TextCapitalization.words,
                              validator: _required('Enter your shop name'),
                            ),
                            const SizedBox(height: 14),
                            _field(
                              label: 'Owner / Master Name',
                              controller: _ownerController,
                              icon: Icons.person_outline,
                              hint: 'e.g. Ustad Muhammad Tariq',
                              capitalization: TextCapitalization.words,
                              validator: _required('Enter the owner name'),
                            ),
                            const SizedBox(height: 14),
                            _field(
                              label: 'Mobile / WhatsApp Number',
                              controller: _phoneController,
                              icon: Icons.phone_outlined,
                              hint: '300 1234567',
                              keyboardType: TextInputType.phone,
                              prefixText: '+92  ',
                              validator: (value) {
                                final digits = (value ?? '').replaceAll(
                                  RegExp(r'\D'),
                                  '',
                                );
                                final validNumber =
                                    digits.length == 10 ||
                                    (digits.length == 11 &&
                                        digits.startsWith('0'));
                                return !validNumber
                                    ? 'Enter a valid mobile number'
                                    : null;
                              },
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'City',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              initialValue: _city,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.location_on_outlined),
                              ),
                              items: [
                                for (final city in _cities)
                                  DropdownMenuItem(
                                    value: city,
                                    child: Text(city),
                                  ),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _city = value);
                                }
                              },
                            ),
                            const SizedBox(height: 14),
                            _field(
                              label: 'Password',
                              controller: _passwordController,
                              icon: Icons.lock_outline,
                              hint: 'At least 6 characters',
                              obscureText: _obscurePassword,
                              onToggleVisibility: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              validator: (value) =>
                                  value == null || value.length < 6
                                  ? 'Use at least 6 characters'
                                  : null,
                            ),
                            const SizedBox(height: 14),
                            _field(
                              label: 'Confirm Password',
                              controller: _confirmController,
                              icon: Icons.lock_outline,
                              hint: 'Enter your password again',
                              obscureText: _obscureConfirm,
                              onToggleVisibility: () => setState(
                                () => _obscureConfirm = !_obscureConfirm,
                              ),
                              validator: (value) =>
                                  value != _passwordController.text
                                  ? 'Passwords do not match'
                                  : null,
                            ),
                            const SizedBox(height: 20),
                            FilledButton.icon(
                              onPressed: _registering ? null : _register,
                              icon: const Icon(Icons.person_add_alt_1),
                              label: Text(
                                _registering
                                    ? 'Saving account…'
                                    : 'Account Banayein & Shuru Karein',
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () => context.go('/auth/login'),
                              child: const Text(
                                'Pehle se account hai? Login Karein',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Your account is stored securely on this device. Online sync and OTP verification are not enabled.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF475569), fontSize: 12),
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

  Widget _field({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    TextCapitalization capitalization = TextCapitalization.none,
    String? prefixText,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textCapitalization: capitalization,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            prefixText: prefixText,
            suffixIcon: onToggleVisibility == null
                ? null
                : IconButton(
                    tooltip: obscureText ? 'Show password' : 'Hide password',
                    onPressed: onToggleVisibility,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  String? Function(String?) _required(String message) =>
      (value) => value == null || value.trim().isEmpty ? message : null;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _registering = true);
    try {
      final passwordHash = await PinLockService.hashPassword(
        _passwordController.text,
      );
      final phoneDigits = _phoneController.text.replaceAll(RegExp(r'\D'), '');
      final phoneNumber = phoneDigits.startsWith('0')
          ? phoneDigits.substring(1)
          : phoneDigits;
      await ref
          .read(appRepositoryProvider)
          .registerLocalAccount(
            shopName: _shopController.text,
            ownerName: _ownerController.text,
            phone: '+92 $phoneNumber',
            city: _city,
            passwordHash: passwordHash,
          );
      if (!mounted) return;
      ref.invalidate(shopSettingsProvider);
      ref.read(appSessionProvider.notifier).signIn();
      context.go('/onboarding/language');
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not create account: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _registering = false);
    }
  }
}
