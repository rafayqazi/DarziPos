import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class KarigarScreen extends ConsumerWidget {
  const KarigarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staffState = ref.watch(karigarsProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showEditor(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Karigar'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: Column(
            children: [
              const ShopHeader(),
              const SizedBox(height: 18),
              _PayrollSummary(staffState: staffState),
              const SizedBox(height: 22),
              const SectionHeading(
                'Active Karigars & Piece-Rates',
                trailing: Text('Offline records'),
              ),
              Expanded(
                child: staffState.when(
                  data: (staff) => staff.isEmpty
                      ? const Center(
                          child: Text(
                            'No karigars yet. Add your first staff member.',
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.only(bottom: 80),
                          itemCount: staff.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) => _KarigarCard(
                            karigar: staff[index],
                            onEdit: () => _showEditor(context, staff[index]),
                            onArchive: () =>
                                _confirmArchive(context, ref, staff[index]),
                          ),
                        ),
                  error: (error, _) =>
                      Center(child: Text('Could not load karigars: $error')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showEditor(BuildContext context, [Karigar? karigar]) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _KarigarEditorSheet(karigar: karigar),
    );
  }

  Future<void> _confirmArchive(
    BuildContext context,
    WidgetRef ref,
    Karigar karigar,
  ) async {
    final archive = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Archive ${karigar.name}?'),
        content: const Text('Their existing work and payout history is kept.'),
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
    if (archive != true || !context.mounted) return;
    try {
      await ref.read(appRepositoryProvider).softDeleteKarigar(karigar.id);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not archive karigar: $error')),
        );
      }
    }
  }
}

class _PayrollSummary extends ConsumerWidget {
  const _PayrollSummary({required this.staffState});

  final AsyncValue<List<Karigar>> staffState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = staffState.value ?? const <Karigar>[];
    var completedItems = 0;
    var unpaidTotal = 0.0;
    for (final karigar in staff) {
      final records =
          ref.watch(karigarAssignmentsProvider(karigar.id)).value ??
          const <KarigarAssignmentRecord>[];
      final unpaid = records.where(
        (record) =>
            record.assignment.status == 'done' &&
            record.assignment.payoutId == null,
      );
      completedItems += unpaid.fold<int>(
        0,
        (sum, record) => sum + record.item.quantity,
      );
      unpaidTotal += unpaid.fold<double>(
        0,
        (sum, record) =>
            sum + record.assignment.agreedRate * record.item.quantity,
      );
    }
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: () => context.go('/khata'),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Unpaid Completed Work',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
              ),
              const SizedBox(height: 4),
              Text(
                'Rs. ${_amount(unpaidTotal)}',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.checkroom, size: 18, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '$completedItems completed suits · ${staff.length} active staff',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 18,
                    color: Colors.white,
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

class _KarigarCard extends ConsumerWidget {
  const _KarigarCard({
    required this.karigar,
    required this.onEdit,
    required this.onArchive,
  });

  final Karigar karigar;
  final VoidCallback onEdit;
  final VoidCallback onArchive;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workState = ref.watch(karigarAssignmentsProvider(karigar.id));
    final orders = ref.watch(ordersProvider).value ?? const <OrderRecord>[];
    final work = workState.value ?? const <KarigarAssignmentRecord>[];
    final unpaid = work.where(
      (record) =>
          record.assignment.status == 'done' &&
          record.assignment.payoutId == null,
    );
    final amount = unpaid.fold<double>(
      0,
      (sum, record) =>
          sum + record.assignment.agreedRate * record.item.quantity,
    );
    final completedQuantity = unpaid.fold<int>(
      0,
      (sum, record) => sum + record.item.quantity,
    );

    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primarySoft,
                foregroundColor: AppColors.primary,
                child: Text(_initials(karigar.name)),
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
                      '${_roleName(karigar.role)} · Rs. ${_amount(karigar.defaultRatePerSuit)}/suit',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (action) {
                  if (action == 'edit') onEdit();
                  if (action == 'archive') onArchive();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'archive', child: Text('Archive')),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (workState.isLoading)
            const LinearProgressIndicator()
          else if (workState.hasError)
            Text('Could not load assigned work: ${workState.error}')
          else if (work.isEmpty)
            const Text('No work assigned yet.')
          else
            for (final record in work.take(4))
              _AssignmentTile(
                record: record,
                onComplete: record.assignment.status == 'assigned'
                    ? () => _completeWork(context, ref, record)
                    : null,
              ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: orders.isEmpty
                      ? null
                      : () => _assignWork(context, ref, karigar, orders),
                  icon: const Icon(Icons.add_task),
                  label: const Text('Assign Work'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: amount <= 0
                      ? null
                      : () => _payNow(context, ref, karigar, amount),
                  icon: const Icon(Icons.payments_outlined),
                  label: Text(
                    amount > 0 ? 'Pay Rs. ${_amount(amount)}' : 'No payout due',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          if (completedQuantity > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '$completedQuantity completed suit${completedQuantity == 1 ? '' : 's'} awaiting payout.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _completeWork(
    BuildContext context,
    WidgetRef ref,
    KarigarAssignmentRecord record,
  ) async {
    try {
      await ref
          .read(appRepositoryProvider)
          .markKarigarWorkDone(record.assignment.id);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not complete assignment: $error')),
        );
      }
    }
  }

  Future<void> _assignWork(
    BuildContext context,
    WidgetRef ref,
    Karigar karigar,
    List<OrderRecord> orders,
  ) async {
    final candidates = [
      for (final order in orders)
        for (final item in order.items)
          if (item.itemStatus != 'delivered')
            (
              id: item.id,
              label:
                  '${order.order.orderNumber} · ${order.customer.fullName} · ${item.garmentName} × ${item.quantity}',
            ),
    ];
    if (candidates.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active order items are available.')),
      );
      return;
    }
    final assignment =
        await showDialog<({String itemId, String workType, double rate})>(
          context: context,
          builder: (context) => _AssignWorkDialog(
            candidates: candidates,
            defaultRate: karigar.defaultRatePerSuit,
          ),
        );
    if (assignment == null || !context.mounted) return;
    try {
      await ref
          .read(appRepositoryProvider)
          .assignWork(
            karigarId: karigar.id,
            orderItemId: assignment.itemId,
            workType: assignment.workType,
            agreedRate: assignment.rate,
          );
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not assign work: $error')),
        );
      }
    }
  }

  Future<void> _payNow(
    BuildContext context,
    WidgetRef ref,
    Karigar karigar,
    double amount,
  ) async {
    final deduction = await showDialog<double>(
      context: context,
      builder: (context) => _PayoutDialog(name: karigar.name, gross: amount),
    );
    if (deduction == null || !context.mounted) return;
    try {
      await ref
          .read(appRepositoryProvider)
          .recordKarigarPayout(
            karigarId: karigar.id,
            advanceDeducted: deduction,
            note: 'Payout for completed work',
          );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payout posted to Khata expenses.')),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not record payout: $error')),
        );
      }
    }
  }
}

class _AssignmentTile extends StatelessWidget {
  const _AssignmentTile({required this.record, required this.onComplete});

  final KarigarAssignmentRecord record;
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    final assignment = record.assignment;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        '${record.order.orderNumber} · ${record.item.garmentName} × ${record.item.quantity}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${record.customer.fullName} · ${assignment.workType} · Rs. ${_amount(assignment.agreedRate * record.item.quantity)} · ${assignment.status}',
      ),
      trailing: onComplete == null
          ? StatusPill(assignment.payoutId == null ? 'Done' : 'Paid')
          : IconButton(
              tooltip: 'Mark work complete',
              onPressed: onComplete,
              icon: const Icon(Icons.check_circle_outline),
            ),
    );
  }
}

class _KarigarEditorSheet extends ConsumerStatefulWidget {
  const _KarigarEditorSheet({this.karigar});

  final Karigar? karigar;

  @override
  ConsumerState<_KarigarEditorSheet> createState() =>
      _KarigarEditorSheetState();
}

class _KarigarEditorSheetState extends ConsumerState<_KarigarEditorSheet> {
  late final _nameController = TextEditingController(
    text: widget.karigar?.name ?? '',
  );
  late final _phoneController = TextEditingController(
    text: widget.karigar?.phone ?? '',
  );
  late final _rateController = TextEditingController(
    text: (widget.karigar?.defaultRatePerSuit ?? 0).toStringAsFixed(0),
  );
  late String _role = widget.karigar?.role ?? 'all';
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _rateController.dispose();
    super.dispose();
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.karigar == null ? 'Add Karigar' : 'Edit Karigar',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _role,
            decoration: const InputDecoration(labelText: 'Work role'),
            items: const [
              DropdownMenuItem(value: 'all', child: Text('All work')),
              DropdownMenuItem(value: 'cutting', child: Text('Cutting')),
              DropdownMenuItem(value: 'stitching', child: Text('Stitching')),
              DropdownMenuItem(
                value: 'press',
                child: Text('Press / finishing'),
              ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _role = value);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _rateController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Default rate per suit (Rs.)',
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Saving…' : 'Save Karigar'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    final rate = double.tryParse(_rateController.text.trim());
    if (name.isEmpty || rate == null || rate < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a name and valid non-negative rate.'),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(appRepositoryProvider)
          .saveKarigar(
            KarigarDraft(
              name: name,
              phone: _phoneController.text,
              role: _role,
              defaultRate: rate,
            ),
            id: widget.karigar?.id,
          );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save karigar: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _AssignWorkDialog extends StatefulWidget {
  const _AssignWorkDialog({
    required this.candidates,
    required this.defaultRate,
  });

  final List<({String id, String label})> candidates;
  final double defaultRate;

  @override
  State<_AssignWorkDialog> createState() => _AssignWorkDialogState();
}

class _AssignWorkDialogState extends State<_AssignWorkDialog> {
  late String _itemId = widget.candidates.first.id;
  late final _rateController = TextEditingController(
    text: widget.defaultRate.toStringAsFixed(0),
  );
  String _workType = 'stitching';

  @override
  void dispose() {
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Assign order work'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            initialValue: _itemId,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Order item'),
            items: [
              for (final candidate in widget.candidates)
                DropdownMenuItem(
                  value: candidate.id,
                  child: Text(candidate.label, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _itemId = value);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _workType,
            decoration: const InputDecoration(labelText: 'Work type'),
            items: const [
              DropdownMenuItem(value: 'cutting', child: Text('Cutting')),
              DropdownMenuItem(value: 'stitching', child: Text('Stitching')),
              DropdownMenuItem(value: 'press', child: Text('Press')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _workType = value);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _rateController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Agreed rate per suit',
            ),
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
            final rate = double.tryParse(_rateController.text);
            if (rate == null || rate < 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enter a valid work rate.')),
              );
              return;
            }
            Navigator.pop(context, (
              itemId: _itemId,
              workType: _workType,
              rate: rate,
            ));
          },
          child: const Text('Assign'),
        ),
      ],
    );
  }
}

class _PayoutDialog extends StatefulWidget {
  const _PayoutDialog({required this.name, required this.gross});

  final String name;
  final double gross;

  @override
  State<_PayoutDialog> createState() => _PayoutDialogState();
}

class _PayoutDialogState extends State<_PayoutDialog> {
  final _advanceController = TextEditingController(text: '0');

  @override
  void dispose() {
    _advanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Payout ${widget.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Completed work gross: Rs. ${_amount(widget.gross)}'),
          const SizedBox(height: 12),
          TextField(
            controller: _advanceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Advance to deduct (Rs.)',
            ),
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
            final deduction = double.tryParse(_advanceController.text);
            if (deduction == null ||
                deduction < 0 ||
                deduction > widget.gross) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Advance must be between zero and gross amount.',
                  ),
                ),
              );
              return;
            }
            Navigator.pop(context, deduction);
          },
          child: const Text('Confirm payout'),
        ),
      ],
    );
  }
}

String _roleName(String role) => switch (role) {
  'cutting' => 'Cutting',
  'stitching' => 'Stitching',
  'press' => 'Press / finishing',
  _ => 'All work',
};

String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  return parts.take(2).map((part) => part[0].toUpperCase()).join();
}

String _amount(num amount) => amount
    .toStringAsFixed(0)
    .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',');
