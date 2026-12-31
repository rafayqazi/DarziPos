import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class KarigarScreen extends StatelessWidget {
  const KarigarScreen({super.key});

  static const _staff = [
    _Karigar(
      name: 'Ustad Aslam',
      role: 'Stitching Master',
      initials: 'UA',
      suits: 18,
      rate: 450,
      gross: 8100,
      advance: 2000,
    ),
    _Karigar(
      name: 'Master Imran',
      role: 'Cutting Master',
      initials: 'MI',
      suits: 20,
      rate: 400,
      gross: 8000,
      advance: 1500,
    ),
    _Karigar(
      name: 'Tariq Bhai',
      role: 'Coat & Waistcoat',
      initials: 'TB',
      suits: 14,
      rate: 550,
      gross: 7700,
      advance: 0,
    ),
    _Karigar(
      name: 'Sajid Ali',
      role: 'Ladies & Finishing',
      initials: 'SA',
      suits: 10,
      rate: 460,
      gross: 4600,
      advance: 1000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddKarigar(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Karigar'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const ShopHeader(),
              const SizedBox(height: 18),
              _PayrollSummary(onTap: () => context.go('/khata')),
              const SizedBox(height: 22),
              const SectionHeading(
                'Active Karigars & Piece-Rates',
                trailing: Text('Mon – Sun'),
              ),
              for (final karigar in _staff) ...[
                _KarigarCard(karigar: karigar),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 72),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddKarigar(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => const _AddKarigarSheet(),
    );
  }
}

class _PayrollSummary extends StatelessWidget {
  const _PayrollSummary({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This Week Karigar Payroll',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
              ),
              const SizedBox(height: 4),
              Text(
                'Rs. 28,400',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SummaryFact(
                    icon: Icons.checkroom,
                    text: '62 Suits Completed',
                  ),
                  SizedBox(height: 8),
                  _SummaryFact(
                    icon: Icons.account_balance_wallet_outlined,
                    text: 'Payments auto-record in Khata',
                  ),
                  SizedBox(height: 8),
                  _SummaryFact(icon: Icons.people_outline, text: '4 Staff'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryFact extends StatelessWidget {
  const _SummaryFact({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.white),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ],
    );
  }
}

class _KarigarCard extends StatelessWidget {
  const _KarigarCard({required this.karigar});

  final _Karigar karigar;

  @override
  Widget build(BuildContext context) {
    final net = karigar.gross - karigar.advance;
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primarySoft,
                foregroundColor: AppColors.primary,
                child: Text(karigar.initials),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      karigar.name,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      karigar.role,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              StatusPill('${karigar.suits} suits'),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final cellWidth = (constraints.maxWidth - 18) / 2;
              final metrics = [
                _PayMetric(
                  width: constraints.maxWidth,
                  label: 'Piece-rate',
                  value: 'Rs. ${karigar.rate}/suit',
                ),
                _PayMetric(
                  width: constraints.maxWidth,
                  label: 'Gross Earned',
                  value: 'Rs. ${_formatAmount(karigar.gross)}',
                ),
                _PayMetric(
                  width: constraints.maxWidth,
                  label: 'Advance Taken',
                  value: '- Rs. ${_formatAmount(karigar.advance)}',
                  valueColor: AppColors.danger,
                ),
                _PayMetric(
                  width: constraints.maxWidth,
                  label: 'Net Payable',
                  value: 'Rs. ${_formatAmount(net)}',
                  valueColor: AppColors.primary,
                ),
              ];
              if (constraints.maxWidth < 450) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var index = 0; index < metrics.length; index++) ...[
                      metrics[index],
                      if (index != metrics.length - 1)
                        const SizedBox(height: 12),
                    ],
                  ],
                );
              }
              return Wrap(
                spacing: 18,
                runSpacing: 14,
                children: [
                  for (final metric in metrics)
                    _PayMetric(
                      width: cellWidth,
                      label: metric.label,
                      value: metric.value,
                      valueColor: metric.valueColor,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push('/orders'),
                  icon: const Icon(Icons.list_alt),
                  label: const Text('View Suits'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _showPayoutDialog(context, karigar, net),
                  icon: const Icon(Icons.payments_outlined),
                  label: const Text('Pay Now'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(int amount) => amount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );

  Future<void> _showPayoutDialog(
    BuildContext context,
    _Karigar karigar,
    int amount,
  ) async {
    final shouldPay = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pay ${karigar.name}?'),
        content: Text(
          'Record Rs. ${_formatAmount(amount)} as this week’s payout?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm Payout'),
          ),
        ],
      ),
    );
    if (shouldPay != true || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payout screen is ready to post to the local Khata.'),
      ),
    );
  }
}

class _PayMetric extends StatelessWidget {
  const _PayMetric({
    required this.width,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final double width;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddKarigarSheet extends StatelessWidget {
  const _AddKarigarSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Add Karigar', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(labelText: 'Name')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Phone')),
          const SizedBox(height: 12),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Default rate per suit (Rs.)',
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Save Karigar'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Karigar {
  const _Karigar({
    required this.name,
    required this.role,
    required this.initials,
    required this.suits,
    required this.rate,
    required this.gross,
    required this.advance,
  });

  final String name;
  final String role;
  final String initials;
  final int suits;
  final int rate;
  final int gross;
  final int advance;
}
