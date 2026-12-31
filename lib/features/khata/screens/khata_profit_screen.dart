import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/backup/excel_export_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/screen_components.dart';

class KhataProfitScreen extends ConsumerStatefulWidget {
  const KhataProfitScreen({super.key});

  @override
  ConsumerState<KhataProfitScreen> createState() => _KhataProfitScreenState();
}

class _KhataProfitScreenState extends ConsumerState<KhataProfitScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  bool _exporting = false;

  @override
  Widget build(BuildContext context) {
    final entriesState = ref.watch(ledgerEntriesProvider);
    final entries = entriesState.value ?? const <LedgerEntry>[];
    final monthEntries = entries
        .where(
          (entry) =>
              entry.entryDate.year == _month.year &&
              entry.entryDate.month == _month.month,
        )
        .toList();
    final income = monthEntries
        .where((entry) => entry.entryType == 'income')
        .fold<double>(0, (total, entry) => total + entry.amount);
    final expenses = monthEntries
        .where((entry) => entry.entryType == 'expense')
        .fold<double>(0, (total, entry) => total + entry.amount);
    final breakdown = _expenseBreakdown(monthEntries);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddEntry,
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
                    onPressed:
                        _month.year == DateTime.now().year &&
                            _month.month == DateTime.now().month
                        ? null
                        : () => setState(
                            () => _month = DateTime(
                              _month.year,
                              _month.month + 1,
                            ),
                          ),
                    icon: const Icon(Icons.chevron_right),
                  ),
                  IconButton(
                    tooltip: 'Export Khata',
                    onPressed: _exporting ? null : _exportMonth,
                    icon: _exporting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.ios_share),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _ProfitCard(income: income, expenses: expenses),
              const SizedBox(height: 20),
              SectionHeading(
                'Expense Breakdown',
                trailing: Text(
                  formatCurrency(expenses),
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              SurfaceCard(
                child: breakdown.isEmpty
                    ? const Text('No expenses recorded this month.')
                    : Column(
                        children: [
                          for (var index = 0; index < breakdown.length; index++)
                            _ExpenseRow(
                              label: _categoryLabel(breakdown[index].$1),
                              amount: breakdown[index].$2,
                              ratio: expenses == 0
                                  ? 0
                                  : breakdown[index].$2 / expenses,
                              color:
                                  _categoryColors[index %
                                      _categoryColors.length],
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: 20),
              SectionHeading(
                'Daily Ledger',
                trailing: Text(
                  '${monthEntries.length} entries',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: entriesState.when(
                  data: (_) => monthEntries.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          child: Text('No Khata entries for this month.'),
                        )
                      : Column(
                          children: [
                            for (
                              var index = 0;
                              index < monthEntries.length;
                              index++
                            ) ...[
                              _LedgerRow(
                                entry: monthEntries[index],
                                onDelete: () =>
                                    _deleteEntry(monthEntries[index]),
                              ),
                              if (index != monthEntries.length - 1)
                                const Divider(height: 1),
                            ],
                          ],
                        ),
                  error: (error, _) => Text('Could not load Khata: $error'),
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),
              const SizedBox(height: 84),
            ],
          ),
        ),
      ),
    );
  }

  List<(String, double)> _expenseBreakdown(List<LedgerEntry> entries) {
    final totals = <String, double>{};
    for (final entry in entries.where((row) => row.entryType == 'expense')) {
      totals.update(
        entry.category,
        (value) => value + entry.amount,
        ifAbsent: () => entry.amount,
      );
    }
    return totals.entries.map((entry) => (entry.key, entry.value)).toList()
      ..sort((left, right) => right.$2.compareTo(left.$2));
  }

  String _categoryLabel(String category) => switch (category) {
    'karigar_wage' => 'Karigar Wages',
    'karigar_advance' => 'Karigar Advance',
    'rent' => 'Rent',
    'bills' => 'Bills',
    'supplies' => 'Supplies',
    'chai' => 'Chai',
    'transport' => 'Transport',
    'order_payment' => 'Order Payments',
    'other' => 'Other',
    _ => category,
  };

  Future<void> _showAddEntry() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _AddLedgerEntrySheet(
        onSave: (type, category, amount, note) => ref
            .read(appRepositoryProvider)
            .addLedgerEntry(
              entryType: type,
              category: category,
              amount: amount,
              note: note,
            ),
      ),
    );
  }

  Future<void> _exportMonth() async {
    setState(() => _exporting = true);
    final exportMonth = _month;
    try {
      final repository = ref.read(appRepositoryProvider);
      final entries = await repository
          .watchLedgerEntries(month: exportMonth)
          .first;
      final orders = await repository.watchOrders().first;
      final file = await ExcelExportService().exportMonth(
        month: exportMonth,
        ledgerEntries: entries,
        orders: orders,
        outputDirectory: await getTemporaryDirectory(),
      );
      if (!mounted) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text:
              'DarziPOS ${DateFormat('MMMM yyyy').format(exportMonth)} report',
        ),
      );
    } catch (error) {
      if (mounted) _showMessage('Could not export Khata workbook: $error');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _deleteEntry(LedgerEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Archive Khata entry?'),
        content: Text(
          '${_categoryLabel(entry.category)} · ${formatCurrency(entry.amount)} will be hidden from the ledger.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Archive'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(appRepositoryProvider).softDeleteLedgerEntry(entry.id);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

const _categoryColors = [
  AppColors.primary,
  Color(0xFF2563EB),
  Color(0xFFD97706),
  Color(0xFF7C3AED),
  Color(0xFF0D9488),
  Color(0xFFDC2626),
];

class _ProfitCard extends StatelessWidget {
  const _ProfitCard({required this.income, required this.expenses});

  final double income;
  final double expenses;

  @override
  Widget build(BuildContext context) {
    final profit = income - expenses;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Net Profit',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            formatCurrency(profit),
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),
          const Divider(color: Colors.white30),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ProfitAmount(
                  label: 'Income',
                  amount: formatCurrency(income),
                ),
              ),
              Expanded(
                child: _ProfitAmount(
                  label: 'Expenses',
                  amount: formatCurrency(expenses),
                ),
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
  final double amount;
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
                formatCurrency(amount),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: ratio.clamp(0, 1),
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
  const _LedgerRow({required this.entry, required this.onDelete});

  final LedgerEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final income = entry.entryType == 'income';
    final color = income ? AppColors.primary : AppColors.danger;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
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
              income ? Icons.south_west : Icons.north_east,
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
                  entry.note?.trim().isNotEmpty == true
                      ? entry.note!
                      : entry.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${entry.category} · ${formatDate(entry.entryDate, pattern: 'dd MMM, hh:mm a')}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${income ? '+' : '−'} ${formatCurrency(entry.amount)}',
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
          IconButton(
            tooltip: 'Archive entry',
            onPressed: onDelete,
            icon: const Icon(Icons.archive_outlined, size: 20),
          ),
        ],
      ),
    );
  }
}

class _AddLedgerEntrySheet extends StatefulWidget {
  const _AddLedgerEntrySheet({required this.onSave});

  final Future<void> Function(
    String type,
    String category,
    double amount,
    String? note,
  )
  onSave;

  @override
  State<_AddLedgerEntrySheet> createState() => _AddLedgerEntrySheetState();
}

class _AddLedgerEntrySheetState extends State<_AddLedgerEntrySheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _type = 'expense';
  String _category = 'other';
  String? _error;
  bool _saving = false;

  static const _categories = [
    'order_payment',
    'karigar_wage',
    'karigar_advance',
    'rent',
    'bills',
    'supplies',
    'chai',
    'transport',
    'other',
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(
        _type,
        _category,
        double.parse(_amountController.text),
        _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error.toString();
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Form(
        key: _formKey,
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
                ButtonSegment(value: 'expense', label: Text('Expense')),
                ButtonSegment(value: 'income', label: Text('Income')),
              ],
              selected: {_type},
              onSelectionChanged: (value) => setState(() {
                _type = value.first;
                _category = _type == 'income' ? 'order_payment' : 'other';
              }),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final category in _categories)
                  DropdownMenuItem(
                    value: category,
                    child: Text(_label(category)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _category = value);
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Amount (Rs.)'),
              validator: (value) {
                final amount = double.tryParse(value ?? '');
                return amount == null || amount <= 0
                    ? 'Enter an amount greater than zero'
                    : null;
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Saving…' : 'Save Entry'),
            ),
          ],
        ),
      ),
    );
  }

  String _label(String key) => switch (key) {
    'order_payment' => 'Order payment',
    'karigar_wage' => 'Karigar wages',
    'karigar_advance' => 'Karigar advance',
    'bills' => 'Bills',
    _ => '${key[0].toUpperCase()}${key.substring(1)}',
  };
}
