import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_repository.dart';
import '../../../core/security/app_session.dart';
import '../../../core/security/pin_lock_service.dart';
import '../../../core/theme/app_colors.dart';

class QuickPinUnlockScreen extends ConsumerStatefulWidget {
  const QuickPinUnlockScreen({super.key});

  @override
  ConsumerState<QuickPinUnlockScreen> createState() =>
      _QuickPinUnlockScreenState();
}

class _QuickPinUnlockScreenState extends ConsumerState<QuickPinUnlockScreen> {
  String _pin = '';
  bool _checking = false;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(shopSettingsProvider).value;
    final shopName = settings?.shopName.trim();
    final initials = shopName == null || shopName.isEmpty
        ? 'DP'
        : shopName
              .split(RegExp(r'\s+'))
              .take(2)
              .map((word) => word.substring(0, 1).toUpperCase())
              .join();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 1),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: AppColors.primarySoft,
                        foregroundColor: AppColors.primary,
                        child: Text(
                          initials,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Chip(
                        avatar: const Icon(
                          Icons.storefront_outlined,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        label: Text(
                          shopName?.isNotEmpty == true ? shopName! : 'DarziPOS',
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Shop PIN Lagayein',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 22),
                      Semantics(
                        liveRegion: true,
                        label: '${_pin.length} of 4 PIN digits entered',
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var index = 0; index < 4; index++) ...[
                              if (index > 0) const SizedBox(width: 20),
                              Container(
                                width: 15,
                                height: 15,
                                decoration: BoxDecoration(
                                  color: index < _pin.length
                                      ? AppColors.primary
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: index < _pin.length
                                        ? AppColors.primary
                                        : const Color(0xFFCBD5E1),
                                    width: 2,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (_checking) ...[
                        const SizedBox(height: 16),
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ],
                    ],
                  ),
                  _buildKeypad(),
                  Column(
                    children: [
                      TextButton(
                        onPressed: () => context.go('/auth/login'),
                        child: const Text('Use password instead'),
                      ),
                      TextButton(
                        onPressed: _showOtpUnavailable,
                        child: const Text(
                          'PIN bhool gaye? OTP se reset karein',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    final keys = <Widget>[];
    for (var number = 1; number <= 9; number++) {
      keys.add(_key(number.toString(), () => _addDigit(number.toString())));
    }
    keys.add(
      _key(
        '',
        () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Biometric unlock unavailable'),
            content: const Text(
              'Fingerprint unlock is not configured on this device. Enter your PIN instead.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        ),
        icon: Icons.fingerprint,
        filled: true,
        tooltip: 'Fingerprint unlock unavailable',
      ),
    );
    keys.add(_key('0', () => _addDigit('0')));
    keys.add(
      _key(
        '',
        _pin.isEmpty
            ? null
            : () => setState(() => _pin = _pin.substring(0, _pin.length - 1)),
        icon: Icons.backspace_outlined,
        filled: true,
        tooltip: 'Backspace',
      ),
    );

    return SizedBox(
      width: 300,
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.25,
        children: keys,
      ),
    );
  }

  Widget _key(
    String label,
    VoidCallback? onPressed, {
    IconData? icon,
    bool filled = false,
    String? tooltip,
  }) {
    return Tooltip(
      message: tooltip ?? label,
      child: OutlinedButton(
        onPressed: _checking ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: filled ? AppColors.primarySoft : Colors.white,
          foregroundColor: filled ? AppColors.primary : const Color(0xFF0F172A),
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: icon == null
            ? Text(
                label,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              )
            : Icon(icon, size: 26),
      ),
    );
  }

  void _addDigit(String digit) {
    if (_pin.length >= 4 || _checking) return;
    final nextPin = '$_pin$digit';
    setState(() => _pin = nextPin);
    if (nextPin.length == 4) _unlock(nextPin);
  }

  Future<void> _unlock(String pin) async {
    setState(() => _checking = true);
    try {
      final settings = await ref
          .read(appRepositoryProvider)
          .ensureShopSettings();
      final hash = settings.appPinHash;
      final isValid = hash != null && await PinLockService.verifyPin(pin, hash);
      if (!mounted) return;
      if (!isValid) {
        setState(() => _pin = '');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Incorrect PIN. Try again.')),
        );
        return;
      }
      ref.read(appSessionProvider.notifier).signIn();
      context.go(settings.onboardingDone ? '/home' : '/onboarding/language');
    } catch (error) {
      if (mounted) {
        setState(() => _pin = '');
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not verify PIN: $error')));
      }
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  void _showOtpUnavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'PIN recovery via OTP is not set up yet. Use your account password.',
        ),
      ),
    );
  }
}
