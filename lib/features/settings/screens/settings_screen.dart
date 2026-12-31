import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/locale_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _pinEnabled = false;
  String _unit = 'Inches';

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final language = locale.countryCode == 'PK'
        ? 'Roman Urdu'
        : locale.languageCode == 'ur'
        ? 'Urdu'
        : 'English';

    return Scaffold(
      body: SafeArea(
        child: ScreenContent(
          maxWidth: 760,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Go back',
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      'Settings & Backup',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const Text('Offline'),
                ],
              ),
              const SizedBox(height: 12),
              _LocalBackupCard(onBackup: () => _showMessage('Local backup')),
              const SizedBox(height: 20),
              const SectionHeading('Shop & Receipts'),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.storefront_outlined,
                      title: 'Shop Profile & Logo',
                      subtitle: 'Al-Madina Tailors • Peshawar',
                      onTap: () => _showProfileDialog(context),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.receipt_long_outlined,
                      title: 'Slip Terms & Footer',
                      subtitle: 'Please bring this slip on delivery',
                      onTap: () => _showTextDialog(
                        context,
                        title: 'Slip Terms & Footer',
                        initialText: 'Please bring this slip on delivery',
                      ),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.print_outlined,
                      title: 'Bluetooth Printer Setup',
                      subtitle: 'No printer paired',
                      onTap: () => _showPrinterInfo(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeading('Language & Defaults'),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.translate,
                      title: 'App Language',
                      subtitle: language,
                      onTap: () => context.push('/onboarding/language'),
                    ),
                    const Divider(height: 1, indent: 58),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.straighten,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 14),
                          const Expanded(child: Text('Default Unit')),
                          SegmentedButton<String>(
                            segments: const [
                              ButtonSegment(value: 'Inches', label: Text('In')),
                              ButtonSegment(value: 'cm', label: Text('cm')),
                            ],
                            selected: {_unit},
                            onSelectionChanged: (value) =>
                                setState(() => _unit = value.first),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.checkroom_outlined,
                      title: 'Measurement Templates',
                      subtitle: 'Shalwar Kameez, Kurta, Coat',
                      onTap: () => context.push('/measurements/new'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeading('Privacy & Data'),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    SwitchListTile(
                      value: _pinEnabled,
                      onChanged: (value) {
                        setState(() => _pinEnabled = value);
                        if (value) _showPinSetup(context);
                      },
                      secondary: const Icon(
                        Icons.lock_outline,
                        color: AppColors.primary,
                      ),
                      title: const Text('Profit Privacy PIN'),
                      subtitle: const Text('Lock Khata and profit totals'),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.archive_outlined,
                      title: 'Export All Data',
                      subtitle: 'Customers, Orders & Khata',
                      onTap: () => _showMessage('Data export'),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.delete_forever_outlined,
                      title: 'Delete Account',
                      subtitle: 'Permanently erase shop data',
                      iconColor: AppColors.danger,
                      onTap: () => _confirmDelete(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'DarziPOS · Your data stays on this device',
                  style: TextStyle(color: Color(0xFF78837D)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showMessage(String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action will be available from local app storage.'),
      ),
    );
  }

  Future<void> _showProfileDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Shop Profile'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Shop name')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Owner name')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Phone')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _showTextDialog(
    BuildContext context, {
    required String title,
    required String initialText,
  }) async {
    final controller = TextEditingController(text: initialText);
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'Receipt message'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  Future<void> _showPrinterInfo(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bluetooth Printer'),
        content: const Text(
          'No printer is paired. Pair a 58mm or 80mm Bluetooth printer in device settings, then try again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Future<void> _showPinSetup(BuildContext context) async {
    final pinController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set 4-digit PIN'),
        content: TextField(
          controller: pinController,
          maxLength: 4,
          keyboardType: TextInputType.number,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Profit privacy PIN'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, pinController.text.length == 4),
            child: const Text('Save PIN'),
          ),
        ],
      ),
    );
    pinController.dispose();
    if (confirmed != true && mounted) setState(() => _pinEnabled = false);
  }

  Future<void> _confirmDelete(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete shop data?'),
        content: const Text(
          'This action cannot be undone. Create a local backup before continuing.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(context),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _LocalBackupCard extends StatelessWidget {
  const _LocalBackupCard({required this.onBackup});

  final VoidCallback onBackup;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.phone_android, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Local Backup Ready',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Data stays on this device · Last backup: not yet',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Backup Now',
            onPressed: onBackup,
            color: Colors.white,
            icon: const Icon(Icons.backup_outlined),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = AppColors.primary,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
