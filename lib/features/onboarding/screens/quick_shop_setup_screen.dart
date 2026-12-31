import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';

class QuickShopSetupScreen extends ConsumerStatefulWidget {
  const QuickShopSetupScreen({super.key});

  @override
  ConsumerState<QuickShopSetupScreen> createState() =>
      _QuickShopSetupScreenState();
}

class _QuickShopSetupScreenState extends ConsumerState<QuickShopSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _dailyLimitController = TextEditingController(text: '15');
  String _city = 'Lahore';
  bool _saving = false;
  bool _profilePrefillScheduled = false;

  static const _cities = [
    'Lahore',
    'Karachi',
    'Islamabad',
    'Rawalpindi',
    'Faisalabad',
    'Multan',
    'Peshawar',
    'Quetta',
  ];

  @override
  void dispose() {
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _dailyLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.watch(shopSettingsProvider).value;
    if (!_profilePrefillScheduled &&
        account?.authPasswordHash != null &&
        account!.shopName.isNotEmpty) {
      _profilePrefillScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _shopNameController.text = account.shopName;
        _ownerNameController.text = account.ownerName;
        _phoneController.text = account.phone.replaceFirst(
          RegExp(r'^\+?92\s*'),
          '',
        );
        setState(() {
          if (_cities.contains(account.city)) _city = account.city;
        });
      });
    }
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          tooltip: 'Go back to language selection',
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const Spacer(),
                        Text(
                          'Step 2 of 2',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(
                      value: 1,
                      color: AppColors.primary,
                      backgroundColor: AppColors.primarySoft,
                      borderRadius: BorderRadius.all(Radius.circular(99)),
                    ),
                    const SizedBox(height: 30),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Quick Shop Setup',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Enter your shop details to personalize customer receipts and WhatsApp alerts.',
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _shopNameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Shop Name',
                        hintText: 'e.g. Al-Madina Tailors',
                        prefixIcon: Icon(Icons.storefront_outlined),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter your shop name'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _ownerNameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Owner Name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter the owner name'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'WhatsApp / Mobile Number',
                        prefixText: '+92  ',
                        prefixIcon: Icon(Icons.phone_outlined),
                        hintText: '300 1234567',
                      ),
                      validator: (value) =>
                          value == null || value.trim().length < 10
                          ? 'Enter a valid mobile number'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _addressController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Shop Address (optional)',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _city,
                      decoration: const InputDecoration(
                        labelText: 'City',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      items: [
                        for (final city in _cities)
                          DropdownMenuItem(value: city, child: Text(city)),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _city = value);
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _dailyLimitController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Daily suit capacity',
                        helperText: 'Warn before accepting more suits than your shop can finish in a day.',
                        prefixIcon: Icon(Icons.event_available_outlined),
                      ),
                      validator: (value) {
                        final limit = int.tryParse(value ?? '');
                        return limit == null || limit < 1 || limit > 1000
                            ? 'Enter a limit from 1 to 1000'
                            : null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '100% Offline Ready — Data stays safe on your phone',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        onPressed: _saving ? null : _save,
                        iconAlignment: IconAlignment.end,
                        icon: const Icon(Icons.check),
                        label: Text(
                          _saving ? 'Saving…' : 'Start Using DarziPOS',
                        ),
                      ),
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

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(appRepositoryProvider)
          .saveShopProfile(
            shopName: _shopNameController.text,
            ownerName: _ownerNameController.text,
            phone: '+92 ${_phoneController.text.trim()}',
            address: _addressController.text,
            city: _city,
            dailySuitLimit: int.parse(_dailyLimitController.text),
          );
      if (mounted) context.go('/home');
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save shop settings: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
