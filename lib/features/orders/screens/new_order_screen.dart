import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class NewOrderScreen extends ConsumerStatefulWidget {
  const NewOrderScreen({super.key, this.customerId});

  final String? customerId;

  @override
  ConsumerState<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends ConsumerState<NewOrderScreen> {
  final _advanceController = TextEditingController(text: '1500');
  final _discountController = TextEditingController(text: '100');
  final List<_GarmentLine> _items = [
    _GarmentLine(name: 'Shalwar Kameez', quantity: 2, price: 1800),
  ];
  String _paymentMethod = 'Cash';
  bool _urgent = true;
  late DateTime _bookingDate = DateTime.now();
  late DateTime _trialDate = DateTime.now().add(const Duration(days: 3));
  late DateTime _dueDate = DateTime.now().add(const Duration(days: 7));
  String? _customerId;
  int _dueSuits = 0;
  DateTime? _nextOpenDate;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _customerId = widget.customerId;
    _refreshCapacity();
  }

  double get _subtotal =>
      _items.fold(0, (total, item) => total + item.quantity * item.price);
  double get _discount => double.tryParse(_discountController.text) ?? 0;
  double get _total => (_subtotal - _discount).clamp(0, double.infinity);
  double get _advance => double.tryParse(_advanceController.text) ?? 0;
  double get _balance => (_total - _advance).clamp(0, double.infinity);

  @override
  void dispose() {
    _advanceController.dispose();
    _discountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customersState = ref.watch(customersProvider);
    final customers = customersState.value ?? const <CustomerSummary>[];
    final settings = ref.watch(shopSettingsProvider).value;
    final customerId = customers.any((row) => row.customer.id == _customerId)
        ? _customerId
        : customers.length == 1
        ? customers.first.customer.id
        : null;

    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _saving ? null : () => _saveOrder(print: false),
                child: const Text('Save Order'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                onPressed: _saving ? null : () => _saveOrder(print: true),
                icon: const Icon(Icons.print_outlined),
                label: const Text('Save & Print Slip'),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: ScreenContent(
          maxWidth: 760,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Order',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text('Order #${settings?.nextOrderNumber ?? 104}'),
                      ],
                    ),
                  ),
                  StatusPill('#${settings?.nextOrderNumber ?? 104}'),
                ],
              ),
              const SizedBox(height: 12),
              _customerSelector(context, customersState, customers, customerId),
              const SizedBox(height: 10),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: InkWell(
                  onTap: () => context.push(
                    _customerId == null
                        ? '/measurements/new'
                        : '/measurements/new?customerId=${Uri.encodeComponent(_customerId!)}',
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.straighten, color: AppColors.primary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Measurement Profile',
                              style: TextStyle(color: Colors.black54),
                            ),
                            Text(
                              'Eid 2026 Slim Fit',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SectionHeading(
                'Garment Items',
                trailing: Text(
                  '${_items.length} item${_items.length == 1 ? '' : 's'} added',
                ),
              ),
              for (var index = 0; index < _items.length; index++) ...[
                _GarmentCard(
                  item: _items[index],
                  tag: '#104-${String.fromCharCode(65 + index)}',
                  onRemove: _items.length == 1
                      ? null
                      : () => setState(() => _items.removeAt(index)),
                ),
                const SizedBox(height: 10),
              ],
              OutlinedButton.icon(
                onPressed: _addGarment,
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('+ Add Another Suit (e.g. Waistcoat)'),
              ),
              const SizedBox(height: 20),
              const SectionHeading('Schedule & Delivery'),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 520 ? 3 : 1;
                  return GridView.count(
                    crossAxisCount: columns,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 8,
                    childAspectRatio: columns == 1 ? 5.2 : 2.4,
                    children: [
                      _DateTile(
                        label: 'Booking Date',
                        date: _bookingDate,
                        onTap: () => _selectDate(context, 'booking'),
                      ),
                      _DateTile(
                        label: 'Trial (Opt.)',
                        date: _trialDate,
                        onTap: () => _selectDate(context, 'trial'),
                      ),
                      _DateTile(
                        label: 'Delivery Date',
                        date: _dueDate,
                        onTap: () => _selectDate(context, 'due'),
                      ),
                    ],
                  );
                },
              ),
              if (_dueSuits >= (settings?.dailySuitLimit ?? 15))
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: _CapacityWarning(),
                ),
              if (_dueSuits >= (settings?.dailySuitLimit ?? 15))
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    _nextOpenDate == null
                        ? '$_dueSuits suits are already due that day (limit ${settings?.dailySuitLimit ?? 15}).'
                        : '$_dueSuits suits are already due that day (limit ${settings?.dailySuitLimit ?? 15}). Next open date: ${_formatDate(_nextOpenDate!)}.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                value: _urgent,
                onChanged: (value) => setState(() => _urgent = value),
                secondary: const Icon(Icons.bolt, color: AppColors.accent),
                title: const Text('Urgent Order'),
                subtitle: const Text('Priority mark on Karigar slip'),
              ),
              const SizedBox(height: 12),
              const SectionHeading('Billing Summary'),
              SurfaceCard(
                child: Column(
                  children: [
                    _SummaryLine(label: 'Subtotal', amount: _subtotal),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(child: Text('Discount')),
                        SizedBox(
                          width: 110,
                          child: TextField(
                            controller: _discountController,
                            textAlign: TextAlign.end,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              prefixText: 'Rs. ',
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 22),
                    _SummaryLine(
                      label: 'Total Bill',
                      amount: _total,
                      bold: true,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Expanded(child: Text('Advance Paid')),
                        SizedBox(
                          width: 130,
                          child: TextField(
                            controller: _advanceController,
                            textAlign: TextAlign.end,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              prefixText: 'Rs. ',
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _SummaryLine(label: 'Remaining Balance', amount: _balance),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeading('Payment Method'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final method in [
                    'Cash',
                    'JazzCash',
                    'Easypaisa',
                    'Raast / Bank',
                  ])
                    ChoiceChip(
                      label: Text(method),
                      selected: _paymentMethod == method,
                      onSelected: (_) =>
                          setState(() => _paymentMethod = method),
                      avatar: method == 'Cash'
                          ? const Icon(Icons.payments_outlined, size: 18)
                          : null,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment screenshot will be stored offline.'),
                  ),
                ),
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text('Attach Payment Screenshot (Optional)'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addGarment() {
    setState(() {
      _items.add(_GarmentLine(name: 'Waistcoat', quantity: 1, price: 1200));
    });
  }

  Future<void> _selectDate(BuildContext context, String target) async {
    final initial = switch (target) {
      'booking' => _bookingDate,
      'trial' => _trialDate,
      _ => _dueDate,
    };
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (date == null || !mounted) return;
    setState(() {
      switch (target) {
        case 'booking':
          _bookingDate = date;
        case 'trial':
          _trialDate = date;
        default:
          _dueDate = date;
          _dueSuits = 0;
          _nextOpenDate = null;
      }
    });
    if (target == 'due') _refreshCapacity();
  }

  Widget _customerSelector(
    BuildContext context,
    AsyncValue<List<CustomerSummary>> state,
    List<CustomerSummary> customers,
    String? selectedId,
  ) {
    return SurfaceCard(
      child: state.when(
        data: (_) {
          if (customers.isEmpty) {
            return Row(
              children: [
                const Expanded(
                  child: Text('Add a customer before creating an order.'),
                ),
                TextButton(
                  onPressed: () => context.go('/customers'),
                  child: const Text('Add customer'),
                ),
              ],
            );
          }
          return DropdownButtonFormField<String>(
            initialValue: selectedId,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Customer',
              prefixIcon: Icon(Icons.person_outline),
            ),
            items: [
              for (final summary in customers)
                DropdownMenuItem(
                  value: summary.customer.id,
                  child: Text(
                    '${summary.customer.fullName} • ${summary.customer.customCode}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _customerId = value),
          );
        },
        error: (error, _) => Text('Could not load customers: $error'),
        loading: () => const LinearProgressIndicator(),
      ),
    );
  }

  Future<void> _refreshCapacity() async {
    try {
      final repository = ref.read(appRepositoryProvider);
      final settings = await repository.ensureShopSettings();
      final limit = settings.dailySuitLimit;
      final count = await repository.countActiveSuitsDue(_dueDate);
      DateTime? nextOpenDate;
      if (count >= limit) {
        for (var offset = 1; offset <= 60; offset++) {
          final candidate = _dueDate.add(Duration(days: offset));
          if (await repository.countActiveSuitsDue(candidate) < limit) {
            nextOpenDate = candidate;
            break;
          }
        }
      }
      if (!mounted) return;
      setState(() {
        _dueSuits = count;
        _nextOpenDate = nextOpenDate;
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not check daily capacity: $error')),
      );
    }
  }

  Future<void> _saveOrder({required bool print}) async {
    final availableCustomers = ref.read(customersProvider).value;
    final customerId =
        _customerId ??
        (availableCustomers?.length == 1
            ? availableCustomers!.first.customer.id
            : null);
    if (customerId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select a customer first.')));
      return;
    }
    setState(() => _saving = true);
    try {
      final orderId = await ref
          .read(appRepositoryProvider)
          .createOrder(
            OrderDraft(
              customerId: customerId,
              bookingDate: _bookingDate,
              trialDate: _trialDate,
              dueDate: _dueDate,
              isUrgent: _urgent,
              discount: _discount,
              initialPayment: _advance,
              paymentMethod: switch (_paymentMethod) {
                'JazzCash' => 'jazzcash',
                'Easypaisa' => 'easypaisa',
                'Raast / Bank' => 'raast',
                _ => 'cash',
              },
              items: [
                for (final item in _items)
                  OrderItemDraft(
                    garmentName: item.name,
                    quantity: item.quantity,
                    unitPrice: item.price,
                  ),
              ],
            ),
          );
      if (!mounted) return;
      if (print) {
        context.push('/orders/receipt?orderId=$orderId');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order saved on this device.')),
        );
        context.go('/orders');
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not save order: $error')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _formatDate(DateTime date) =>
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
}

class _GarmentLine {
  const _GarmentLine({
    required this.name,
    required this.quantity,
    required this.price,
  });

  final String name;
  final int quantity;
  final double price;
}

class _GarmentCard extends StatelessWidget {
  const _GarmentCard({
    required this.item,
    required this.tag,
    required this.onRemove,
  });

  final _GarmentLine item;
  final String tag;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final total = item.quantity * item.price;
    return SurfaceCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.checkroom, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.quantity}x ${item.name}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text('Tag $tag', style: Theme.of(context).textTheme.bodySmall),
                Text(
                  'Rs. ${item.price.toStringAsFixed(0)} each · Ban Collar',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            'Rs. ${total.toStringAsFixed(0)}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (onRemove != null)
            IconButton(onPressed: onRemove, icon: const Icon(Icons.close)),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.date,
    required this.onTap,
  });

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formatted =
        '${date.day.toString().padLeft(2, '0')} '
        '${_month(date.month)}${date.year == 2026 ? '' : ' ${date.year}'}';
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(formatted, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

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
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.amount,
    this.bold = false,
  });

  final String label;
  final double amount;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
    );
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text('Rs. ${amount.toStringAsFixed(0)}', style: style),
      ],
    );
  }
}

class _CapacityWarning extends StatelessWidget {
  const _CapacityWarning();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3CC8F)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: AppColors.accent),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Eid capacity is nearly full for this date. Consider the next open day.',
            ),
          ),
        ],
      ),
    );
  }
}
