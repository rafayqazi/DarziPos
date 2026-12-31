import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final actions = <({String label, IconData icon, String route})>[
      (label: 'New Order', icon: Icons.add, route: '/orders/new'),
      (
        label: 'Add Customer',
        icon: Icons.person_add_alt_1,
        route: '/customers',
      ),
      (label: 'Take Naap', icon: Icons.straighten, route: '/measurements/new'),
      (label: 'Add Expense', icon: Icons.receipt_long, route: '/khata'),
      (label: 'Scan QR', icon: Icons.qr_code_scanner, route: '/orders/receipt'),
    ];

    return Scaffold(
      body: SafeArea(
        child: ScreenContent(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: ListView(
            children: [
              ShopHeader(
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
                        value: '8 Suits',
                        caption: '3 Ready for pickup',
                        icon: Icons.local_shipping_outlined,
                      ),
                      MetricCard(
                        title: 'Pending Udhaar',
                        value: 'Rs. 24,500',
                        caption: 'From 11 customers',
                        icon: Icons.pending_actions,
                        color: AppColors.accent,
                        backgroundColor: const Color(0xFFFFF2CC),
                      ),
                      MetricCard(
                        title: 'Active Orders',
                        value: '34',
                        caption: '14 Stitching · 12 Cut',
                        icon: Icons.checkroom,
                        color: const Color(0xFF7048C8),
                        backgroundColor: const Color(0xFFF0EAFE),
                      ),
                      MetricCard(
                        title: 'Monthly Profit',
                        value: 'Rs. 86,200',
                        caption: '+12% vs last month',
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
                  child: const Text('See All (8)'),
                ),
              ),
              const _DueOrderCard(
                initials: 'TM',
                name: 'Tariq Mahmood',
                detail: 'Order #104 · 2 Shalwar Kameez',
                note: 'Trial 5:00 PM · Ustaz Tariq',
                status: 'Trial',
                balance: 'Rs. 1,500',
                statusColor: AppColors.accent,
              ),
              const SizedBox(height: 10),
              const _DueOrderCard(
                initials: 'KS',
                name: 'Kamran Siddiqui',
                detail: 'Order #098 · 1 Waistcoat, 1 Kurta',
                note: '1 day overdue · Master Aslam',
                status: 'Overdue',
                balance: 'Rs. 3,200',
                statusColor: AppColors.danger,
              ),
              const SizedBox(height: 10),
              const _DueOrderCard(
                initials: 'BA',
                name: 'Bilal Ahmed',
                detail: 'Order #107 · 3 Cotton Suits',
                note: 'Packed & ready for pickup',
                status: 'Ready',
                balance: 'Rs. 2,000',
                statusColor: Color(0xFF16803C),
              ),
              const SizedBox(height: 20),
              SectionHeading(
                'Eid Capacity',
                trailing: Text(
                  '12 / 15 suits today',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: 0.8,
                      minHeight: 8,
                      borderRadius: BorderRadius.all(Radius.circular(99)),
                      color: AppColors.accent,
                      backgroundColor: Color(0xFFFFF2CC),
                    ),
                    SizedBox(height: 10),
                    Text('Almost full — suggest the next open delivery date.'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Material(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => context.go('/orders'),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.notifications_active_outlined,
                          color: AppColors.accent,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Unclaimed Suits',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '2 ready orders have been waiting over 30 days.',
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Send WhatsApp reminders',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DueOrderCard extends StatelessWidget {
  const _DueOrderCard({
    required this.initials,
    required this.name,
    required this.detail,
    required this.note,
    required this.status,
    required this.balance,
    required this.statusColor,
  });

  final String initials;
  final String name;
  final String detail;
  final String note;
  final String status;
  final String balance;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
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
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                    Text(detail),
                    Text(note, style: Theme.of(context).textTheme.bodySmall),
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
                balance,
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'WhatsApp reminder',
                onPressed: () {},
                icon: const Icon(Icons.chat_outlined),
              ),
              const SizedBox(width: 4),
              IconButton.filledTonal(
                tooltip: 'Call customer',
                onPressed: () {},
                icon: const Icon(Icons.call_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
