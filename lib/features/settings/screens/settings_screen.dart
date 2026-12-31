import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/backup/zip_backup_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/security/pin_lock_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/screen_components.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _backupBusy = false;

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final settings = ref.watch(shopSettingsProvider).value;
    final language = locale.countryCode == 'PK'
        ? 'Roman Urdu'
        : locale.languageCode == 'ur'
        ? 'Urdu'
        : 'English';
    final shopTitle = settings?.shopName.trim().isNotEmpty == true
        ? settings!.shopName
        : 'Shop details not set';
    final city = settings?.city ?? '';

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
              _LocalBackupCard(
                lastBackupAt: settings?.lastBackupAt,
                busy: _backupBusy,
                onBackup: _backup,
                onRestore: _restore,
              ),
              const SizedBox(height: 20),
              const SectionHeading('Shop & Receipts'),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.storefront_outlined,
                      title: 'Shop Profile & Logo',
                      subtitle: city.isEmpty ? shopTitle : '$shopTitle • $city',
                      onTap: _showProfileDialog,
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.receipt_long_outlined,
                      title: 'Slip Terms & Footer',
                      subtitle: settings?.slipTerms.trim().isNotEmpty == true
                          ? settings!.slipTerms
                          : 'No receipt footer set',
                      onTap: () => _showTextDialog(settings?.slipTerms ?? ''),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.print_outlined,
                      title: 'Bluetooth Printer Setup',
                      subtitle: settings?.printerMac == null
                          ? 'No printer paired'
                          : '${settings!.printerMac} · ${settings.printerPaperWidth}mm',
                      onTap: _showPrinterInfo,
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
                              ButtonSegment(value: 'inch', label: Text('In')),
                              ButtonSegment(value: 'cm', label: Text('cm')),
                            ],
                            selected: {
                              settings?.unitDefault == 'cm' ? 'cm' : 'inch',
                            },
                            onSelectionChanged: (value) =>
                                _setUnit(value.first),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.checkroom_outlined,
                      title: 'Measurement Templates',
                      subtitle: 'Built-in templates and saved profiles',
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
                      value: settings?.pinEnabled ?? false,
                      onChanged: _togglePin,
                      secondary: const Icon(
                        Icons.lock_outline,
                        color: AppColors.primary,
                      ),
                      title: const Text('Profit Privacy PIN'),
                      subtitle: const Text('Lock Khata and profit totals'),
                    ),
                    if (settings?.authPasswordHash != null) ...[
                      const Divider(height: 1, indent: 58),
                      SwitchListTile(
                        value: settings?.appPinHash != null,
                        onChanged: _toggleAppPin,
                        secondary: const Icon(
                          Icons.password_outlined,
                          color: AppColors.primary,
                        ),
                        title: const Text('Quick App PIN'),
                        subtitle: const Text(
                          'Use a 4-digit PIN to lock and unlock the app',
                        ),
                      ),
                    ],
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.archive_outlined,
                      title: 'Export All Data',
                      subtitle: 'Create and share a full local ZIP backup',
                      onTap: _backup,
                    ),
                    const Divider(height: 1, indent: 58),
                    _SettingsTile(
                      icon: Icons.delete_forever_outlined,
                      title: 'Archive Shop Data',
                      subtitle: 'Hide records without deleting their history',
                      iconColor: AppColors.danger,
                      onTap: _confirmArchive,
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

  Future<void> _showProfileDialog() async {
    final settings = await ref.read(appRepositoryProvider).ensureShopSettings();
    if (!mounted) return;
    final shopController = TextEditingController(text: settings.shopName);
    final ownerController = TextEditingController(text: settings.ownerName);
    final phoneController = TextEditingController(text: settings.phone);
    final addressController = TextEditingController(text: settings.address);
    final cityController = TextEditingController(text: settings.city);
    final limitController = TextEditingController(
      text: settings.dailySuitLimit.toString(),
    );
    final formKey = GlobalKey<FormState>();
    final save = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Shop Profile'),
        content: SizedBox(
          width: 420,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: shopController,
                    decoration: const InputDecoration(labelText: 'Shop name'),
                    validator: _required,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: ownerController,
                    decoration: const InputDecoration(labelText: 'Owner name'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Phone'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: 'Address'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: cityController,
                    decoration: const InputDecoration(labelText: 'City'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: limitController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Daily suit capacity',
                    ),
                    validator: (value) {
                      final limit = int.tryParse(value ?? '');
                      return limit == null || limit < 1
                          ? 'Enter a positive suit limit'
                          : null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (save == true && mounted) {
      try {
        await ref
            .read(appRepositoryProvider)
            .saveShopProfile(
              shopName: shopController.text,
              ownerName: ownerController.text,
              phone: phoneController.text,
              address: addressController.text,
              city: cityController.text,
              dailySuitLimit: int.parse(limitController.text),
            );
      } catch (error) {
        _showMessage('Could not save shop profile: $error');
      }
    }
    shopController.dispose();
    ownerController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    limitController.dispose();
  }

  Future<void> _showTextDialog(String currentText) async {
    final controller = TextEditingController(text: currentText);
    final save = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Slip Terms & Footer'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(labelText: 'Receipt message'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (save == true && mounted) {
      try {
        await ref.read(appRepositoryProvider).setSlipTerms(controller.text);
      } catch (error) {
        _showMessage('Could not save receipt terms: $error');
      }
    }
    controller.dispose();
  }

  Future<void> _showPrinterInfo() async {
    final settings = await ref.read(appRepositoryProvider).ensureShopSettings();
    if (!mounted) return;
    final macController = TextEditingController(
      text: settings.printerMac ?? '',
    );
    var paperWidth = settings.printerPaperWidth == 80 ? 80 : 58;
    final save = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Bluetooth Printer'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: macController,
                decoration: const InputDecoration(
                  labelText: 'Printer MAC address',
                  hintText: 'AA:BB:CC:DD:EE:FF',
                ),
              ),
              const SizedBox(height: 12),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 58, label: Text('58mm')),
                  ButtonSegment(value: 80, label: Text('80mm')),
                ],
                selected: {paperWidth},
                onSelectionChanged: (value) =>
                    setDialogState(() => paperWidth = value.first),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pair the printer in Android Bluetooth settings. Printing still requires a compatible printer service.',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (save == true && mounted) {
      try {
        await ref
            .read(appRepositoryProvider)
            .setPrinter(
              macAddress: macController.text.trim().isEmpty
                  ? null
                  : macController.text.trim(),
              paperWidth: paperWidth,
            );
      } catch (error) {
        _showMessage('Could not save printer settings: $error');
      }
    }
    macController.dispose();
  }

  Future<void> _setUnit(String unit) async {
    try {
      await ref.read(appRepositoryProvider).setDefaultUnit(unit);
    } catch (error) {
      _showMessage('Could not save measurement unit: $error');
    }
  }

  Future<void> _togglePin(bool enabled) async {
    final settings = await ref.read(appRepositoryProvider).ensureShopSettings();
    if (!mounted) return;
    if (enabled) {
      final pin = await _askForNewPin();
      if (pin == null || !mounted) return;
      try {
        final hash = await PinLockService.hashPin(pin);
        await ref.read(appRepositoryProvider).setPrivacyPinHash(hash);
        ref.read(khataUnlockedProvider.notifier).lock();
      } catch (error) {
        _showMessage('Could not save privacy PIN: $error');
      }
      return;
    }
    final hash = settings.profitPinHash;
    if (hash == null) return;
    final pin = await _askForCurrentPin();
    if (pin == null || !mounted) return;
    if (!await PinLockService.verifyPin(pin, hash)) {
      _showMessage('Incorrect PIN. Privacy lock remains enabled.');
      return;
    }
    try {
      await ref.read(appRepositoryProvider).setPrivacyPinHash(null);
      ref.read(khataUnlockedProvider.notifier).lock();
    } catch (error) {
      _showMessage('Could not disable privacy PIN: $error');
    }
  }

  Future<void> _toggleAppPin(bool enabled) async {
    final settings = await ref.read(appRepositoryProvider).ensureShopSettings();
    if (!mounted) return;
    if (enabled) {
      final pin = await _askForNewPin();
      if (pin == null || !mounted) return;
      try {
        final hash = await PinLockService.hashPin(pin);
        await ref.read(appRepositoryProvider).setAppPinHash(hash);
      } catch (error) {
        _showMessage('Could not save quick app PIN: $error');
      }
      return;
    }
    final hash = settings.appPinHash;
    if (hash == null) return;
    final pin = await _askForCurrentPin();
    if (pin == null || !mounted) return;
    if (!await PinLockService.verifyPin(pin, hash)) {
      _showMessage('Incorrect PIN. App lock remains enabled.');
      return;
    }
    try {
      await ref.read(appRepositoryProvider).setAppPinHash(null);
    } catch (error) {
      _showMessage('Could not disable quick app PIN: $error');
    }
  }

  Future<String?> _askForNewPin() async {
    return showDialog<String>(
      context: context,
      builder: (_) => const _NewPinDialog(),
    );
  }

  Future<String?> _askForCurrentPin() async {
    return showDialog<String>(
      context: context,
      builder: (_) => const _CurrentPinDialog(),
    );
  }

  Future<void> _confirmArchive() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Archive shop data?'),
        content: const Text(
          'This keeps the local records and hides them from active screens. Create a backup before continuing.',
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

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Required' : null;

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _backup() async {
    if (_backupBusy) return;
    setState(() => _backupBusy = true);
    try {
      final service = await ZipBackupService.forApp();
      final file = await service.createBackup(ref.read(appDatabaseProvider));
      await ref.read(appRepositoryProvider).setLastBackupAt(DateTime.now());
      if (!mounted) return;
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], text: 'DarziPOS local backup'),
      );
      _showMessage('Backup created: ${file.path}');
    } catch (error) {
      _showMessage('Could not create or share backup: $error');
    } finally {
      if (mounted) setState(() => _backupBusy = false);
    }
  }

  Future<void> _restore() async {
    if (_backupBusy) return;
    try {
      final selection = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['zip'],
      );
      if (selection.isEmpty) return;
      if (!mounted) return;
      final backupPath = selection.single.path;
      if (backupPath == null) {
        throw StateError(
          'The selected backup does not have a local file path.',
        );
      }
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Restore local backup?'),
          content: const Text(
            'This replaces the current database and media with the selected backup.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Restore'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      setState(() => _backupBusy = true);
      final service = await ZipBackupService.forApp();
      try {
        await service.restoreBackup(
          backupFile: File(backupPath),
          currentDatabase: ref.read(appDatabaseProvider),
        );
      } finally {
        ref.invalidate(appDatabaseProvider);
      }
      if (mounted) _showMessage('Backup restored on this device.');
    } catch (error) {
      if (mounted) _showMessage('Could not restore backup: $error');
    } finally {
      if (mounted) setState(() => _backupBusy = false);
    }
  }
}

class _NewPinDialog extends StatefulWidget {
  const _NewPinDialog();

  @override
  State<_NewPinDialog> createState() => _NewPinDialogState();
}

class _NewPinDialogState extends State<_NewPinDialog> {
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Set 4-digit PIN'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _pinController,
            maxLength: 4,
            keyboardType: TextInputType.number,
            obscureText: true,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            decoration: const InputDecoration(labelText: 'New PIN'),
          ),
          TextField(
            controller: _confirmController,
            maxLength: 4,
            keyboardType: TextInputType.number,
            obscureText: true,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            decoration: const InputDecoration(labelText: 'Confirm PIN'),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final pin = _pinController.text;
            if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
              setState(() => _error = 'Enter four digits.');
              return;
            }
            if (_confirmController.text != pin) {
              setState(() => _error = 'PINs do not match.');
              return;
            }
            Navigator.pop(context, pin);
          },
          child: const Text('Save PIN'),
        ),
      ],
    );
  }
}

class _CurrentPinDialog extends StatefulWidget {
  const _CurrentPinDialog();

  @override
  State<_CurrentPinDialog> createState() => _CurrentPinDialogState();
}

class _CurrentPinDialogState extends State<_CurrentPinDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Confirm current PIN'),
    content: TextField(
      controller: _controller,
      maxLength: 4,
      keyboardType: TextInputType.number,
      obscureText: true,
      decoration: const InputDecoration(labelText: 'Current PIN'),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _controller.text),
        child: const Text('Verify'),
      ),
    ],
  );
}

class _LocalBackupCard extends StatelessWidget {
  const _LocalBackupCard({
    required this.onBackup,
    required this.onRestore,
    required this.lastBackupAt,
    required this.busy,
  });

  final VoidCallback onBackup;
  final VoidCallback onRestore;
  final DateTime? lastBackupAt;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final lastBackup = lastBackupAt == null
        ? 'not yet'
        : formatDate(lastBackupAt!);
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Local Backup',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Last backup: $lastBackup',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Restore Backup',
            onPressed: busy ? null : onRestore,
            color: Colors.white,
            icon: const Icon(Icons.restore),
          ),
          IconButton(
            tooltip: 'Backup Now',
            onPressed: busy ? null : onBackup,
            color: Colors.white,
            icon: busy
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.backup_outlined),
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
