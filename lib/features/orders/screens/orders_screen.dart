import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _status = 'All';

  static const _orders = [
    _OrderSummary(
      '#104',
      'Muhammad Bilal',
      '2 Shalwar Kameez',
      'Trial',
      '06 Jan',
      2000,
    ),
    _OrderSummary(
      '#107',
      'Bilal Ahmed',
      '3 Cotton Suits',
      'Ready',
      'Today',
      2000,
    ),
    _OrderSummary(
      '#108',
      'Sanaullah Khan',
      '1 Kurta, 1 Waistcoat',
      'Stitching',
      '12 Jan',
      0,
    ),
    _OrderSummary(
      '#098',
      'Kamran Siddiqui',
      '1 Waistcoat, 1 Kurta',
      'Overdue',
      'Yesterday',
      3200,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final visible = _status == 'All'
        ? _orders
        : _orders.where((order) => order.status == _status).toList();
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
              ShopHeader(onSearch: () {}),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Orders',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Filter orders',
                    onPressed: () {},
                    icon: const Icon(Icons.tune),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final status in [
                      'All',
                      'Pending',
                      'Cutting',
                      'Stitching',
                      'Trial',
                      'Ready',
                      'Overdue',
                    ])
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
              const SizedBox(height: 14),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final order = visible[index];
                    return _OrderCard(order: order);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final _OrderSummary order;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (order.status) {
      'Trial' => AppColors.accent,
      'Ready' => const Color(0xFF16803C),
      'Stitching' => const Color(0xFF7048C8),
      'Overdue' => AppColors.danger,
      _ => const Color(0xFF64748B),
    };
    return SurfaceCard(
      child: InkWell(
        onTap: () => context.push('/orders/receipt'),
        borderRadius: BorderRadius.circular(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Order ${order.number}',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                StatusPill(order.status, color: statusColor),
              ],
            ),
            const SizedBox(height: 8),
            Text(order.customer),
            Text(order.items, style: Theme.of(context).textTheme.bodySmall),
            const Divider(height: 24),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 8,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.event_outlined, size: 18),
                    const SizedBox(width: 6),
                    Text('Due ${order.dueDate}'),
                  ],
                ),
                Text(
                  order.balance == 0 ? 'Paid' : 'Due Rs. ${order.balance}',
                  style: TextStyle(
                    color: order.balance == 0
                        ? AppColors.primary
                        : AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummary {
  const _OrderSummary(
    this.number,
    this.customer,
    this.items,
    this.status,
    this.dueDate,
    this.balance,
  );

  final String number;
  final String customer;
  final String items;
  final String status;
  final String dueDate;
  final int balance;
}
