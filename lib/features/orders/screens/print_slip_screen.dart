import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class PrintSlipScreen extends StatefulWidget {
  const PrintSlipScreen({super.key});

  @override
  State<PrintSlipScreen> createState() => _PrintSlipScreenState();
}

class _PrintSlipScreenState extends State<PrintSlipScreen> {
  String _receiptType = 'Customer Slip';

  @override
  Widget build(BuildContext context) {
    final isTag = _receiptType == 'Cloth Cutting Tag';
    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () => _showPrinterError(context),
                icon: const Icon(Icons.print_outlined),
                label: const Text('Print Bluetooth (58mm)'),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _showShareMessage(context),
                    icon: const Icon(Icons.chat_outlined),
                    label: const Text('Share PDF on WhatsApp'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: 'Print Cloth Tag',
                  onPressed: () => setState(
                    () => _receiptType = isTag
                        ? 'Customer Slip'
                        : 'Cloth Cutting Tag',
                  ),
                  icon: const Icon(Icons.content_cut),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ScreenContent(
          maxWidth: 560,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Print Slip & WhatsApp Receipt',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const Text('Order #104 · Ready to print or share'),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close receipt preview',
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'Customer Slip',
                    label: Text('Customer Slip (58mm)'),
                  ),
                  ButtonSegment(
                    value: 'Cloth Cutting Tag',
                    label: Text('Cloth Tag'),
                  ),
                ],
                selected: {_receiptType},
                onSelectionChanged: (value) =>
                    setState(() => _receiptType = value.first),
              ),
              const SizedBox(height: 18),
              Center(
                child: isTag
                    ? const _CuttingTagPreview()
                    : const _CustomerSlipPreview(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPrinterError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'No Bluetooth printer connected. Pair a printer in Settings first.',
        ),
      ),
    );
  }

  void _showShareMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Receipt PDF can be shared once PDF export is enabled.'),
      ),
    );
  }
}

class _CustomerSlipPreview extends StatelessWidget {
  const _CustomerSlipPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.content_cut, color: AppColors.primary, size: 30),
          const SizedBox(height: 6),
          Text(
            'Al-Madina Tailors • Peshawar',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const Text('Ph: +92 300 4829104'),
          const Divider(height: 24),
          const _ReceiptLine(label: 'Order ID', value: '#104'),
          const _ReceiptLine(label: 'Customer', value: 'Muhammad Bilal'),
          const _ReceiptLine(label: 'Phone', value: '0300-4829104'),
          const _ReceiptLine(label: 'Delivery Date', value: '06 Jan 2027'),
          const Divider(height: 20),
          const _ReceiptLine(label: '2x Shalwar Kameez', value: 'Rs. 3,600'),
          const _ReceiptLine(label: 'Discount', value: '- Rs. 100'),
          const _ReceiptLine(label: 'Advance Paid', value: 'Rs. 1,500'),
          const _ReceiptLine(
            label: 'Balance Due',
            value: 'Rs. 2,000',
            emphasized: true,
          ),
          const SizedBox(height: 14),
          QrImageView(
            data: 'DARZIPOS:#104',
            version: QrVersions.auto,
            size: 112,
            gapless: false,
          ),
          const SizedBox(height: 3),
          const Text(
            'Scan for live order status',
            style: TextStyle(fontSize: 12, color: Color(0xFF66736B)),
          ),
          const SizedBox(height: 12),
          const Text(
            'Please bring this slip on delivery',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}

class _CuttingTagPreview extends StatelessWidget {
  const _CuttingTagPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.primary, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Text(
            'CUTTING TAG',
            style: TextStyle(
              color: AppColors.primary,
              letterSpacing: 2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '#104-A',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Divider(height: 26),
          const _ReceiptLine(label: 'Customer', value: 'Muhammad Bilal'),
          const _ReceiptLine(label: 'Garment', value: 'Shalwar Kameez × 2'),
          const _ReceiptLine(label: 'Fabric', value: 'Navy wash & wear'),
          const _ReceiptLine(label: 'Rack', value: 'Rack B • H14'),
          const SizedBox(height: 14),
          QrImageView(
            data: 'DARZIPOS:#104-A',
            version: QrVersions.auto,
            size: 100,
            gapless: false,
          ),
          const Text('40.5 Lambai · 18.5 Teera · 24 Bazu'),
        ],
      ),
    );
  }
}

class _ReceiptLine extends StatelessWidget {
  const _ReceiptLine({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: emphasized ? FontWeight.w800 : FontWeight.w500,
      color: emphasized ? AppColors.primary : null,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 8),
          Text(value, style: style),
        ],
      ),
    );
  }
}
