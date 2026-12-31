import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class KhataProfitScreen extends StatefulWidget {
  const KhataProfitScreen({super.key});

  @override
  State<KhataProfitScreen> createState() => _KhataProfitScreenState();
}

class _KhataProfitScreenState extends State<KhataProfitScreen> {
  DateTime _month = DateTime(2026, 12);

  static const _expenses = [
    ('Karigar Wages', 'Rs. 28,400', 0.51, AppColors.primary),
    ('Rent', 'Rs. 15,000', 0.27, Color(0xFF2563EB)),
    ('Electricity / Bills', 'Rs. 6,200', 0.11, Color(0xFFD97706)),
    ('Supplies (Thread/Bukram)', 'Rs. 4,100', 0.07, Color(0xFF7C3AED)),
    ('Chai / Transport', 'Rs. 2,100', 0.04, Color(0xFF0D9488)),
  ];

  static const _entries = [
    _LedgerEntry(
      title: 'Advance • Order #104',
      detail: 'Muhammad Bilal • Cash • 11:20 AM',
      amount: '+ Rs. 1,500',
      income: true,
    ),
    _LedgerEntry(
      title: 'Payout • Ustad Aslam',
      detail: 'Karigar Wages • Auto-synced • 10:45 AM',
      amount: '- Rs. 6,100',
      income: false,
    ),
    _LedgerEntry(
      title: 'Thread Cones',
      detail: 'Supplies • Saddar Market • 09:30 AM',
      amount: '- Rs. 2,600',
      income: false,
    ),
    _LedgerEntry(
      title: 'Balance • Order #098',
      detail: 'Sanaullah Khan • Easypaisa • Yesterday',
      amount: '+ Rs. 3,200',
      income: true,
    ),
    _LedgerEntry(
      title: 'Chai & Transport',
      detail: 'Shop Staff • Cash • Yesterday',
      amount: '- Rs. 450',
      income: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntry(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Expense / Income'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const ShopHeader(),
              const SizedBox(height: 18),
              Row(
                children: [
                  IconButton(
                    tooltip: 'Previous month',
                    onPressed: () => setState(
                      () => _month = DateTime(_month.year, _month.month - 1),
                    ),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  const Icon(Icons.calendar_month_outlined),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      DateFormat('MMMM yyyy').format(_month),
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Next month',
                    onPressed: () => setState(
                      () => _month = DateTime(_month.year, _month.month + 1),
                    ),
                    icon: const Icon(Icons.chevron_right),
                  ),
                  IconButton(
                    tooltip: 'Export Khata',
                    onPressed: () => _showMessage(context, 'Khata export'),
                    icon: const Icon(Icons.ios_share),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const _ProfitCard(),
              const SizedBox(height: 20),
              SectionHeading(
                'Expense Breakdown',
                trailing: Text(
                  'Rs. 55,800',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              SurfaceCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 124,
                          height: 124,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const SizedBox.expand(
                                child: CircularProgressIndicator(
                                  value: 0.51,
                                  strokeWidth: 13,
                                  color: AppColors.primary,
                                  backgroundColor: Color(0xFFE9EEE9),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '51%',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  const Text(
                                    'Wages',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            children: [
                              for (final (label, amount, ratio, color)
                                  in _expenses)
                                _ExpenseRow(
                                  label: label,
                                  amount: amount,
                                  ratio: ratio,
                                  color: color,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeading(
                'Daily Ledger',
                trailing: Text(
                  'Today • 30 Dec',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    for (var index = 0; index < _entries.length; index++) ...[
                      _LedgerRow(entry: _entries[index]),
                      if (index != _entries.length - 1)
                        const Divider(height: 1),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 84),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddEntry(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => const _AddLedgerEntrySheet(),
    );
  }

  void _showMessage(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action will be available from local records.')),
    );
  }
}

class _ProfitCard extends StatelessWidget {
  const _ProfitCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Net Profit',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ),
              const Icon(Icons.trending_up, color: Colors.white),
              const SizedBox(width: 6),
              const Text(
                '+14%',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Rs. 86,200',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),
          const Divider(color: Colors.white30),
          const SizedBox(height: 8),
          const Row(
            children: [
              Expanded(
                child: _ProfitAmount(label: 'Income', amount: 'Rs. 142,000'),
              ),
              Expanded(
                child: _ProfitAmount(label: 'Expenses', amount: 'Rs. 55,800'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfitAmount extends StatelessWidget {
  const _ProfitAmount({required this.label, required this.amount});

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 4),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _ExpenseRow extends StatelessWidget {
  const _ExpenseRow({
    required this.label,
    required this.amount,
    required this.ratio,
    required this.color,
  });

  final String label;
  final String amount;
  final double ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                amount,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: ratio,
            minHeight: 5,
            borderRadius: BorderRadius.circular(99),
            color: color,
            backgroundColor: const Color(0xFFE9EEE9),
          ),
        ],
      ),
    );
  }
}

class _LedgerRow extends StatelessWidget {
  const _LedgerRow({required this.entry});

  final _LedgerEntry entry;

  @override
  Widget build(BuildContext context) {
    final color = entry.income ? AppColors.primary : AppColors.danger;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              entry.income ? Icons.south_west : Icons.north_east,
              color: color,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  entry.detail,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            entry.amount,
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _AddLedgerEntrySheet extends StatefulWidget {
  const _AddLedgerEntrySheet();

  @override
  State<_AddLedgerEntrySheet> createState() => _AddLedgerEntrySheetState();
}

class _AddLedgerEntrySheetState extends State<_AddLedgerEntrySheet> {
  String _type = 'Expense';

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add Expense / Income',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Expense', label: Text('Expense')),
              ButtonSegment(value: 'Income', label: Text('Income')),
            ],
            selected: {_type},
            onSelectionChanged: (value) => setState(() => _type = value.first),
          ),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Category')),
          const SizedBox(height: 12),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Amount (Rs.)'),
          ),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Note')),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save Entry'),
          ),
        ],
      ),
    );
  }
}

class _LedgerEntry {
  const _LedgerEntry({
    required this.title,
    required this.detail,
    required this.amount,
    required this.income,
  });

  final String title;
  final String detail;
  final String amount;
  final bool income;
}
