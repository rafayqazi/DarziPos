import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

class QuickShopSetupScreen extends StatefulWidget {
  const QuickShopSetupScreen({super.key});

  @override
  State<QuickShopSetupScreen> createState() => _QuickShopSetupScreenState();
}

class _QuickShopSetupScreenState extends State<QuickShopSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopNameController = TextEditingController(text: 'Al-Madina Tailors');
  final _phoneController = TextEditingController(text: '300 4829104');
  String _city = 'Lahore';
  bool _sendOtp = true;

  static const _cities = [
    'Lahore',
    'Karachi',
    'Islamabad',
    'Rawalpindi',
    'Faisalabad',
    'Multan',
    'Peshawar',
  ];

  @override
  void dispose() {
    _shopNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                    SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                      value: _sendOtp,
                      onChanged: (value) => setState(() => _sendOtp = value),
                      title: const Text('Send OTP via WhatsApp'),
                      subtitle: const Text(
                        'Verify shop number without SMS delay',
                      ),
                      secondary: const Icon(Icons.chat_outlined),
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
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.go('/home');
                          }
                        },
                        iconAlignment: IconAlignment.end,
                        icon: const Icon(Icons.check),
                        label: const Text('Start Using DarziPOS'),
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
}
