import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/backup/pdf_receipt_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class PrintSlipScreen extends ConsumerStatefulWidget {
  const PrintSlipScreen({super.key, this.orderId});

  final String? orderId;

  @override
  ConsumerState<PrintSlipScreen> createState() => _PrintSlipScreenState();
}

class _PrintSlipScreenState extends ConsumerState<PrintSlipScreen> {
  String _receiptType = 'Customer Slip';

  @override
  Widget build(BuildContext context) {
    final ordersState = ref.watch(ordersProvider);
    final settings = ref.watch(shopSettingsProvider).value;
    final order = ordersState.value
        ?.where((record) => record.order.id == widget.orderId)
        .firstOrNull;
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
                label: Text(
                  'Print Bluetooth (${settings?.printerPaperWidth ?? 58}mm)',
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _shareReceipt,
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
                        Text(
                          order == null
                              ? 'Order receipt preview'
                              : 'Order ${order.order.orderNumber} · Ready to print or share',
                        ),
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
                    label: Text('Customer Slip'),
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
              if (ordersState.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (order == null)
                const SurfaceCard(
                  child: Text(
                    'This receipt could not be loaded. Return to Orders and try again.',
                  ),
                )
              else
                Center(
                  child: isTag
                      ? _CuttingTagPreview(record: order)
                      : _CustomerSlipPreview(record: order, settings: settings),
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
          'Bluetooth printing is not connected yet. Printer settings are saved locally.',
        ),
      ),
    );
  }

  Future<void> _shareReceipt() async {
    final record = ref
        .read(ordersProvider)
        .value
        ?.where((row) => row.order.id == widget.orderId)
        .firstOrNull;
    if (record == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load this order receipt.')),
      );
      return;
    }
    try {
      final bytes = await PdfReceiptService().buildReceipt(
        record: record,
        settings: ref.read(shopSettingsProvider).value,
      );
      if (!mounted) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              name: 'receipt-${record.order.orderNumber}.pdf',
              mimeType: 'application/pdf',
            ),
          ],
          text: 'Receipt for order ${record.order.orderNumber}',
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not create or share receipt PDF: $error'),
          ),
        );
      }
    }
  }
}

class _CustomerSlipPreview extends StatelessWidget {
  const _CustomerSlipPreview({required this.record, required this.settings});

  final OrderRecord record;
  final ShopSetting? settings;

  @override
  Widget build(BuildContext context) {
    final order = record.order;
    final paid = order.paidAmount;
    final terms = settings?.slipTerms.trim() ?? '';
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
            '${settings?.shopName.trim().isNotEmpty == true ? settings!.shopName : 'DarziPOS'}${settings?.city.trim().isNotEmpty == true ? ' • ${settings!.city}' : ''}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          if (settings?.phone.trim().isNotEmpty == true)
            Text(settings!.phone, textAlign: TextAlign.center),
          const Divider(height: 24),
          _ReceiptLine(label: 'Order ID', value: order.orderNumber),
          _ReceiptLine(label: 'Customer', value: record.customer.fullName),
          if (record.customer.phone.trim().isNotEmpty)
            _ReceiptLine(label: 'Phone', value: record.customer.phone),
          _ReceiptLine(label: 'Delivery Date', value: _date(order.dueDate)),
          const Divider(height: 20),
          for (final item in record.items)
            _ReceiptLine(
              label: '${item.quantity}x ${item.garmentName}',
              value: _money(item.quantity * item.unitPrice),
            ),
          if (order.discount > 0)
            _ReceiptLine(
              label: 'Discount',
              value: '- ${_money(order.discount)}',
            ),
          _ReceiptLine(label: 'Total', value: _money(order.totalAmount)),
          _ReceiptLine(label: 'Advance Paid', value: _money(paid)),
          _ReceiptLine(
            label: 'Balance Due',
            value: _money(order.balanceDue),
            emphasized: true,
          ),
          const SizedBox(height: 14),
          QrImageView(
            data: 'DARZIPOS:${order.orderNumber}',
            version: QrVersions.auto,
            size: 112,
            gapless: false,
          ),
          const SizedBox(height: 3),
          const Text(
            'Scan for order identification',
            style: TextStyle(fontSize: 12, color: Color(0xFF66736B)),
          ),
          if (terms.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              terms,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}

class _CuttingTagPreview extends StatelessWidget {
  const _CuttingTagPreview({required this.record});

  final OrderRecord record;

  @override
  Widget build(BuildContext context) {
    final item = record.items.firstOrNull;
    if (item == null) {
      return const SurfaceCard(
        child: Text('No garment item is on this order.'),
      );
    }
    final rack = item.rackNumber;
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
            item.fabricTagCode,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Divider(height: 26),
          _ReceiptLine(label: 'Customer', value: record.customer.fullName),
          _ReceiptLine(
            label: 'Garment',
            value: '${item.garmentName} × ${item.quantity}',
          ),
          if (rack != null && rack.isNotEmpty)
            _ReceiptLine(label: 'Rack', value: rack),
          _ReceiptLine(label: 'Delivery', value: _date(record.order.dueDate)),
          const SizedBox(height: 14),
          QrImageView(
            data: 'DARZIPOS:${item.fabricTagCode}',
            version: QrVersions.auto,
            size: 100,
            gapless: false,
          ),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}

String _money(num amount) =>
    'Rs. ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')}';

String _date(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')} ${_month(date.month)} ${date.year}';

String _month(int month) => const [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
][month - 1];
