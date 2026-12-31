import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/screen_components.dart';

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  final _searchController = TextEditingController();
  String _status = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ordersState = ref.watch(ordersProvider);
    final statuses = [
      'All',
      'Pending',
      'Cutting',
      'Stitching',
      'Trial',
      'Ready',
      'Alteration',
      'Overdue',
      'Delivered',
    ];
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/orders/new'),
        icon: const Icon(Icons.add),
        label: const Text('New Order'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: Column(
            children: [
              const ShopHeader(),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search order or customer',
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final status in statuses)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(status),
                          selected: _status == status,
                          onSelected: (_) => setState(() => _status = status),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ordersState.when(
                  data: (orders) {
                    final visible = orders.where((record) {
                      final query = _query.trim().toLowerCase();
                      final matchesQuery =
                          query.isEmpty ||
                          record.order.orderNumber.toLowerCase().contains(query) ||
                          record.customer.fullName.toLowerCase().contains(query) ||
                          record.customer.phone.toLowerCase().contains(query);
                      final label = _displayStatus(record);
                      final matchesStatus =
                          _status == 'All' ||
                          label.toLowerCase() == _status.toLowerCase();
                      return matchesQuery && matchesStatus;
                    }).toList();
                    if (visible.isEmpty) {
                      return Center(
                        child: Text(
                          orders.isEmpty
                              ? 'No orders yet. Create your first order.'
                              : 'No orders match this filter.',
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.only(bottom: 88, top: 4),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final record = visible[index];
                        return _OrderCard(
                          record: record,
                          statusLabel: _displayStatus(record),
                          onTap: () => _showOrderDetails(record),
                        );
                      },
                    );
                  },
                  error: (error, _) => Center(
                    child: Text('Could not load orders: $error'),
                  ),
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _displayStatus(OrderRecord record) {
    if (record.order.status != 'delivered' &&
        record.order.status != 'cancelled' &&
        record.order.balanceDue > 0 &&
        record.order.dueDate.isBefore(DateTime.now())) {
      return 'Overdue';
    }
    return switch (record.order.status) {
      'pending' => 'Pending',
      'cutting' => 'Cutting',
      'stitching' => 'Stitching',
      'trial' => 'Trial',
      'ready' => 'Ready',
      'alteration' => 'Alteration',
      'delivered' => 'Delivered',
      'cancelled' => 'Cancelled',
      _ => record.order.status,
    };
  }

  Future<void> _showOrderDetails(OrderRecord record) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _OrderDetailsSheet(record: record),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.record,
    required this.statusLabel,
    required this.onTap,
  });

  final OrderRecord record;
  final String statusLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final order = record.order;
    final statusColor = switch (order.status) {
      'trial' => AppColors.accent,
      'ready' => const Color(0xFF16803C),
      'stitching' => const Color(0xFF7048C8),
      'alteration' => AppColors.danger,
      'delivered' => const Color(0xFF0D9488),
      _ => const Color(0xFF64748B),
    };
    final garments = record.items
        .map((item) => '${item.quantity} ${item.garmentName}')
        .join(', ');
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Order ${order.orderNumber}',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  StatusPill(
                    statusLabel,
                    color: statusLabel == 'Overdue'
                        ? AppColors.danger
                        : statusColor,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(record.customer.fullName),
              Text(
                garments.isEmpty ? 'No active items' : garments,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Divider(height: 22),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Due ${formatDate(order.dueDate)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    order.balanceDue == 0
                        ? 'Paid'
                        : 'Due ${formatCurrency(order.balanceDue)}',
                    style: TextStyle(
                      color: order.balanceDue == 0
                          ? AppColors.primary
                          : AppColors.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    order.isUrgent ? Icons.bolt : Icons.chevron_right,
                    color: order.isUrgent ? AppColors.accent : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderDetailsSheet extends ConsumerWidget {
  const _OrderDetailsSheet({required this.record});

  final OrderRecord record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = record.order;
    final itemsState = ref.watch(orderItemsProvider(order.id));
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.78,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Order ${order.orderNumber}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text('${record.customer.fullName} • ${formatDate(order.dueDate)}'),
            const SizedBox(height: 10),
            Text(
              'Total ${formatCurrency(order.totalAmount)}   ·   Paid ${formatCurrency(order.paidAmount)}   ·   Balance ${formatCurrency(order.balanceDue)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: itemsState.when(
                data: (items) => ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) => _OrderItemStatusCard(
                    item: items[index],
                    repository: ref.read(appRepositoryProvider),
                  ),
                ),
                error: (error, _) => Center(
                  child: Text('Could not load items: $error'),
                ),
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: order.balanceDue <= 0
                        ? null
                        : () => _addPayment(context, ref),
                    icon: const Icon(Icons.payments_outlined),
                    label: const Text('Add payment'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () =>
                        context.push('/orders/receipt?orderId=${order.id}'),
                    icon: const Icon(Icons.receipt_long_outlined),
                    label: const Text('Receipt'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addPayment(BuildContext context, WidgetRef ref) async {
    final amountController = TextEditingController();
    var method = 'cash';
    final result = await showDialog<({double amount, String method})>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Record payment'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Balance due: ${formatCurrency(record.order.balanceDue)}'),
              TextField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: 'Amount (Rs.)'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: method,
                decoration: const InputDecoration(labelText: 'Method'),
                items: const [
                  DropdownMenuItem(value: 'cash', child: Text('Cash')),
                  DropdownMenuItem(value: 'jazzcash', child: Text('JazzCash')),
                  DropdownMenuItem(value: 'easypaisa', child: Text('Easypaisa')),
                  DropdownMenuItem(value: 'raast', child: Text('Raast / Bank')),
                ],
                onChanged: (value) {
                  if (value != null) setDialogState(() => method = value);
                },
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
                final amount = double.tryParse(amountController.text);
                if (amount == null || amount <= 0) return;
                Navigator.pop(context, (amount: amount, method: method));
              },
              child: const Text('Save payment'),
            ),
          ],
        ),
      ),
    );
    amountController.dispose();
    if (result == null || !context.mounted) return;
    try {
      await ref.read(appRepositoryProvider).recordPayment(
        orderId: record.order.id,
        amount: result.amount,
        method: result.method,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment and Khata entry saved.')),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save payment: $error')),
        );
      }
    }
  }
}

class _OrderItemStatusCard extends StatefulWidget {
  const _OrderItemStatusCard({
    required this.item,
    required this.repository,
  });

  final OrderItem item;
  final AppRepository repository;

  @override
  State<_OrderItemStatusCard> createState() => _OrderItemStatusCardState();
}

class _OrderItemStatusCardState extends State<_OrderItemStatusCard> {
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return SurfaceCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${item.quantity} × ${item.garmentName}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          Text('Tag ${item.fabricTagCode}'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: item.itemStatus,
            decoration: const InputDecoration(labelText: 'Work status'),
            items: const [
              DropdownMenuItem(value: 'pending', child: Text('Pending')),
              DropdownMenuItem(value: 'cutting', child: Text('Cutting')),
              DropdownMenuItem(value: 'stitching', child: Text('Stitching')),
              DropdownMenuItem(value: 'trial', child: Text('Trial')),
              DropdownMenuItem(value: 'ready', child: Text('Ready')),
              DropdownMenuItem(value: 'alteration', child: Text('Alteration')),
              DropdownMenuItem(value: 'delivered', child: Text('Delivered')),
            ],
            onChanged: _saving ? null : _changeStatus,
          ),
          if (item.rackNumber != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Rack ${item.rackNumber}'),
            ),
        ],
      ),
    );
  }

  Future<void> _changeStatus(String? status) async {
    if (status == null) return;
    String? rackNumber = widget.item.rackNumber;
    if (status == 'ready') {
      rackNumber = await _askRackNumber(rackNumber);
      if (!mounted) return;
    }
    setState(() => _saving = true);
    try {
      await widget.repository.updateOrderItemStatus(
        itemId: widget.item.id,
        status: status,
        rackNumber: rackNumber,
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update item: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<String?> _askRackNumber(String? currentValue) async {
    final controller = TextEditingController(text: currentValue ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rack / hanger number'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Optional location',
            hintText: 'e.g. Rack B · H14',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Skip'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    return result ?? currentValue;
  }
}
