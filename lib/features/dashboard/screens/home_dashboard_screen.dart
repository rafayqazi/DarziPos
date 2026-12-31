import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';
import '../../../shared/widgets/app_sidebar.dart';

class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(shopSettingsProvider).value;
    final ordersState = ref.watch(ordersProvider);
    final ledgerState = ref.watch(ledgerEntriesProvider);
    final orders = ordersState.value ?? const <OrderRecord>[];
    final ledger = ledgerState.value ?? const <LedgerEntry>[];
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final tomorrow = todayStart.add(const Duration(days: 1));
    final monthStart = DateTime(today.year, today.month);
    final activeOrders = orders.where(
      (record) =>
          !const {'delivered', 'cancelled'}.contains(record.order.status),
    );
    final dueToday = activeOrders
        .where(
          (record) =>
              !record.order.dueDate.isBefore(todayStart) &&
              record.order.dueDate.isBefore(tomorrow),
        )
        .expand((record) => record.items)
        .where((item) => item.itemStatus != 'delivered')
        .fold<int>(0, (total, item) => total + item.quantity);
    final readyToday = activeOrders
        .expand((record) => record.items)
        .where((item) => item.itemStatus == 'ready')
        .fold<int>(0, (total, item) => total + item.quantity);
    final balanceOrders = orders
        .where((record) => record.order.balanceDue > 0)
        .toList();
    final balanceTotal = balanceOrders.fold<double>(
      0,
      (total, record) => total + record.order.balanceDue,
    );
    final activeCount = activeOrders.length;
    final stitchingCount = activeOrders
        .where((record) => record.order.status == 'stitching')
        .length;
    final cuttingCount = activeOrders
        .where((record) => record.order.status == 'cutting')
        .length;
    final monthlyEntries = ledger.where(
      (entry) =>
          !entry.entryDate.isBefore(monthStart) &&
          entry.entryDate.isBefore(DateTime(today.year, today.month + 1)),
    );
    final monthlyIncome = monthlyEntries
        .where((entry) => entry.entryType == 'income')
        .fold<double>(0, (total, entry) => total + entry.amount);
    final monthlyExpenses = monthlyEntries
        .where((entry) => entry.entryType == 'expense')
        .fold<double>(0, (total, entry) => total + entry.amount);
    final monthlyProfit = monthlyIncome - monthlyExpenses;
    final unclaimedItems = activeOrders
        .expand((record) => record.items)
        .where(
          (item) =>
              item.itemStatus == 'ready' &&
              item.readyAt != null &&
              item.readyAt!.isBefore(today.subtract(const Duration(days: 30))),
        )
        .toList();
    final unclaimedCount = unclaimedItems.fold<int>(
      0,
      (total, item) => total + item.quantity,
    );
    final capacity = settings?.dailySuitLimit ?? 15;
    final hideProfit = settings?.pinEnabled ?? false;
    final dueOrders =
        activeOrders.where((record) {
          final overdue = record.order.dueDate.isBefore(todayStart);
          final isDueToday =
              !record.order.dueDate.isBefore(todayStart) &&
              record.order.dueDate.isBefore(tomorrow);
          final hasReadyItem = record.items.any(
            (item) => item.itemStatus == 'ready',
          );
          return record.order.isUrgent || overdue || isDueToday || hasReadyItem;
        }).toList()..sort(
          (first, second) =>
              first.order.dueDate.compareTo(second.order.dueDate),
        );
    final actions = <({String label, IconData icon, String route})>[
      (label: 'New Order', icon: Icons.add, route: '/orders/new'),
      (
        label: 'Add Customer',
        icon: Icons.person_add_alt_1,
        route: '/customers',
      ),
      (label: 'Take Naap', icon: Icons.straighten, route: '/measurements/new'),
      (label: 'Add Expense', icon: Icons.receipt_long, route: '/khata'),
      (
        label: 'Inventory',
        icon: Icons.inventory_2_outlined,
        route: '/inventory',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: ScreenContent(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: ListView(
            children: [
              ShopHeader(
                title: settings?.shopName.trim().isNotEmpty == true
                    ? settings!.shopName
                    : 'Al-Madina Tailors',
                onOpenDrawer: AppShellScope.maybeOpenDrawer(context),
                onSearch: () => context.go('/customers'),
                onSettings: () => context.push('/settings'),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: constraints.maxWidth > 700 ? 2.55 : 0.9,
                    children: [
                      MetricCard(
                        title: 'Aaj ki Deliveries',
                        value: '${_count(ordersState, dueToday)} Suits',
                        caption:
                            '${_count(ordersState, readyToday)} ready for pickup',
                        icon: Icons.local_shipping_outlined,
                      ),
                      MetricCard(
                        title: 'Pending Udhaar',
                        value: _money(balanceTotal),
                        caption:
                            '${_count(ordersState, balanceOrders.length)} orders · ${balanceOrders.map((record) => record.customer.id).toSet().length} customers',
                        icon: Icons.pending_actions,
                        color: AppColors.accent,
                        backgroundColor: const Color(0xFFFFF2CC),
                      ),
                      MetricCard(
                        title: 'Active Orders',
                        value: ordersState.isLoading ? '…' : '$activeCount',
                        caption:
                            '$stitchingCount Stitching · $cuttingCount Cutting',
                        icon: Icons.checkroom,
                        color: const Color(0xFF7048C8),
                        backgroundColor: const Color(0xFFF0EAFE),
                      ),
                      MetricCard(
                        title: 'Monthly Profit',
                        value: hideProfit ? '••••••' : _money(monthlyProfit),
                        caption: hideProfit
                            ? 'Protected by Khata PIN'
                            : 'Income minus expenses this month',
                        icon: Icons.trending_up,
                        onTap: () => context.go('/khata'),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var index = 0; index < actions.length; index++)
                    index == 0
                        ? FilledButton.icon(
                            onPressed: () => context.push(actions[index].route),
                            icon: Icon(actions[index].icon),
                            label: Text(actions[index].label),
                          )
                        : OutlineAction(
                            icon: actions[index].icon,
                            label: actions[index].label,
                            onPressed: () => context.push(actions[index].route),
                          ),
                ],
              ),
              const SizedBox(height: 24),
              SectionHeading(
                'Urgent & Due Today',
                trailing: TextButton(
                  onPressed: () => context.go('/orders'),
                  child: Text('See All (${dueOrders.length})'),
                ),
              ),
              if (ordersState.isLoading)
                const LinearProgressIndicator()
              else if (dueOrders.isEmpty)
                const SurfaceCard(
                  child: Text('No urgent or due orders right now.'),
                )
              else
                for (final record in dueOrders.take(3)) ...[
                  _DueOrderCard(record: record, now: today),
                  const SizedBox(height: 10),
                ],
              const SizedBox(height: 12),
              SectionHeading(
                'Eid Capacity',
                trailing: Text(
                  '$dueToday / $capacity suits today',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: dueToday >= capacity
                        ? AppColors.danger
                        : AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: capacity == 0
                          ? 0
                          : (dueToday / capacity).clamp(0.0, 1.0),
                      minHeight: 8,
                      borderRadius: const BorderRadius.all(Radius.circular(99)),
                      color: dueToday >= capacity
                          ? AppColors.danger
                          : AppColors.accent,
                      backgroundColor: const Color(0xFFFFF2CC),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dueToday >= capacity
                          ? 'Daily capacity reached. Consider the next open delivery date.'
                          : 'Remaining capacity: ${capacity - dueToday} suits.',
                    ),
                  ],
                ),
              ),
              if (unclaimedCount > 0) ...[
                const SizedBox(height: 18),
                Material(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => context.go('/orders'),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.notifications_active_outlined,
                            color: AppColors.accent,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Unclaimed Suits',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$unclaimedCount ready suit${unclaimedCount == 1 ? '' : 's'} have been waiting over 30 days.',
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Review orders and contact customers',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _count(AsyncValue<List<OrderRecord>> state, int value) =>
      state.isLoading ? '…' : '$value';
}

class _DueOrderCard extends StatelessWidget {
  const _DueOrderCard({required this.record, required this.now});

  final OrderRecord record;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final items = record.items;
    final garments = items
        .map((item) => '${item.quantity} ${item.garmentName}')
        .join(', ');
    final isOverdue = record.order.dueDate.isBefore(
      DateTime(now.year, now.month, now.day),
    );
    final isReady = items.any((item) => item.itemStatus == 'ready');
    final status = isOverdue
        ? 'Overdue'
        : isReady
        ? 'Ready'
        : _statusName(record.order.status);
    final statusColor = isOverdue
        ? AppColors.danger
        : isReady
        ? const Color(0xFF16803C)
        : record.order.isUrgent
        ? AppColors.accent
        : const Color(0xFF64748B);
    final initials = record.customer.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0].toUpperCase())
        .join();
    final rack = items
        .where((item) => item.itemStatus == 'ready' && item.rackNumber != null)
        .map((item) => item.rackNumber)
        .join(', ');

    return SurfaceCard(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primarySoft,
                foregroundColor: AppColors.primary,
                child: Text(initials),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.customer.fullName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text('${record.order.orderNumber} · $garments'),
                    Text(
                      isOverdue
                          ? 'Delivery overdue · ${_date(record.order.dueDate)}'
                          : isReady
                          ? 'Ready for pickup${rack.isEmpty ? '' : ' · Rack $rack'}'
                          : record.order.isUrgent
                          ? 'Urgent · Delivery ${_date(record.order.dueDate)}'
                          : 'Delivery ${_date(record.order.dueDate)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              StatusPill(status, color: statusColor),
            ],
          ),
          const Divider(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Balance Due',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                _money(record.order.balanceDue),
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextButton(
                onPressed: () => context.go('/orders'),
                child: const Text('Open'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _statusName(String status) => switch (status) {
  'pending' => 'Pending',
  'cutting' => 'Cutting',
  'stitching' => 'Stitching',
  'trial' => 'Trial',
  'alteration' => 'Alteration',
  _ => status,
};

String _money(num amount) =>
    'Rs. ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')}';

String _date(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
