import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/contact_launcher.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/screen_components.dart';

class CustomersScreen extends ConsumerStatefulWidget {
  const CustomersScreen({super.key});

  @override
  ConsumerState<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends ConsumerState<CustomersScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  String _filter = 'All';
  String _query = '';

  List<CustomerSummary> _visibleCustomers(List<CustomerSummary> customers) {
    final query = _query.trim().toLowerCase();
    final inactiveCutoff = DateTime.now().subtract(const Duration(days: 180));
    return customers.where((summary) {
      final customer = summary.customer;
      final matchesQuery =
          query.isEmpty ||
          customer.fullName.toLowerCase().contains(query) ||
          customer.phone.toLowerCase().contains(query) ||
          customer.customCode.toLowerCase().contains(query);
      final matchesFilter = switch (_filter) {
        'With Balance Due' => summary.balanceDue > 0,
        'VIP / Repeat' =>
          customer.habitTag == 'vip' || customer.habitTag == 'advance_only',
        'Gents' => customer.gender == 'male',
        'Ladies' => customer.gender == 'female',
        'Inactive 180+ days' =>
          customer.lastOrderDate == null ||
              customer.lastOrderDate!.isBefore(inactiveCutoff),
        _ => true,
      };
      return matchesQuery && matchesFilter;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customersState = ref.watch(customersProvider);
    final customers = customersState.value ?? const <CustomerSummary>[];
    final filters = [
      'All (${customers.length})',
      'With Balance Due',
      'VIP / Repeat',
      'Gents',
      'Ladies',
      'Inactive 180+ days',
    ];
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCustomer(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Customer'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: Column(
            children: [
              ShopHeader(onSearch: _searchFocusNode.requestFocus),
              const SizedBox(height: 18),
              TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search by name, phone, or ID',
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final option in filters)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(option),
                          selected:
                              _filter == (option.startsWith('All (') ? 'All' : option),
                          onSelected: (_) {
                            setState(
                                  () => _filter = option.startsWith('All (')
                                  ? 'All'
                                  : option,
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: customersState.when(
                  data: (rows) {
                    final visible = _visibleCustomers(rows);
                    if (visible.isEmpty) {
                      return Center(
                        child: Text(
                          rows.isEmpty
                              ? 'No customers yet. Add your first customer.'
                              : 'No customers match your search.',
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.only(bottom: 88),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final summary = visible[index];
                        return _CustomerCard(
                          summary: summary,
                          onEdit: () => _editCustomer(summary.customer),
                          onDelete: () => _deleteCustomer(summary.customer),
                        );
                      },
                    );
                  },
                  error: (error, _) => Center(
                    child: Text('Could not load customers: $error'),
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

  Future<void> _showAddCustomer(BuildContext context) async {
    final added = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _CustomerEditorSheet(
        onSave: (draft) => ref.read(appRepositoryProvider).createCustomer(draft),
      ),
    );
    if (!context.mounted || added != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer saved on this device.')),
    );
  }

  Future<void> _editCustomer(Customer customer) async {
    final updated = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _CustomerEditorSheet(
        customer: customer,
        onSave: (draft) => ref
            .read(appRepositoryProvider)
            .updateCustomer(customer.id, draft),
      ),
    );
    if (!mounted || updated != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer updated.')),
    );
  }

  Future<void> _deleteCustomer(Customer customer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Archive customer?'),
        content: Text(
          '${customer.fullName} will be hidden from the active list. Existing orders will remain.',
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
    await ref.read(appRepositoryProvider).softDeleteCustomer(customer.id);
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({
    required this.summary,
    required this.onEdit,
    required this.onDelete,
  });

  final CustomerSummary summary;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final customer = summary.customer;
    final initials = customer.fullName
        .split(' ')
        .take(2)
        .map((part) => part.characters.first)
        .join();
    return SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.primarySoft,
            foregroundColor: AppColors.primary,
            child: Text(
              initials,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 7,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      customer.fullName,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      customer.customCode,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: const Color(0xFF66736B)),
                    ),
                    StatusPill(
                      switch (customer.habitTag) {
                        'vip' => 'VIP',
                        'advance_only' => 'Advance only',
                        _ => 'Regular',
                      },
                      color: customer.habitTag == 'vip'
                          ? AppColors.accent
                          : AppColors.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(customer.phone),
                Text(
                  customer.lastOrderDate == null
                      ? 'No previous order'
                      : 'Last order: ${formatDate(customer.lastOrderDate!)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 7),
                StatusPill(
                  summary.balanceDue > 0
                      ? 'Due: ${formatCurrency(summary.balanceDue)}'
                      : 'Clear',
                  color: summary.balanceDue > 0
                      ? AppColors.accent
                      : const Color(0xFF16803C),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Column(
            children: [
              IconButton.filledTonal(
                tooltip: 'Call ${customer.fullName}',
                onPressed: () => _launchContact(context, customer.phone),
                icon: const Icon(Icons.call_outlined),
              ),
              IconButton.filledTonal(
                tooltip: 'WhatsApp ${customer.fullName}',
                onPressed: () =>
                    _launchContact(context, customer.phone, whatsapp: true),
                icon: const Icon(Icons.chat_outlined),
              ),
            ],
          ),
          PopupMenuButton<String>(
            tooltip: 'Customer actions',
            onSelected: (action) {
              if (action == 'edit') onEdit();
              if (action == 'archive') onDelete();
              if (action == 'order') {
                context.push('/orders/new?customerId=${customer.id}');
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'order', child: Text('New order')),
              PopupMenuItem(value: 'edit', child: Text('Edit customer')),
              PopupMenuItem(value: 'archive', child: Text('Archive')),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launchContact(
    BuildContext context,
    String phone, {
    bool whatsapp = false,
  }) async {
    if (phone.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Add a phone number before using ${whatsapp ? 'WhatsApp' : 'Call'}.',
          ),
        ),
      );
      return;
    }
    try {
      final launched = whatsapp
          ? await ContactLauncher.openWhatsApp(phone)
          : await ContactLauncher.call(phone);
      if (!context.mounted || launched) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not open ${whatsapp ? 'WhatsApp' : 'the phone app'}.',
          ),
        ),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not open ${whatsapp ? 'WhatsApp' : 'the phone app'}: $error',
          ),
        ),
      );
    }
  }
}

class _CustomerEditorSheet extends StatefulWidget {
  const _CustomerEditorSheet({this.customer, required this.onSave});

  final Customer? customer;
  final Future<void> Function(CustomerDraft draft) onSave;

  @override
  State<_CustomerEditorSheet> createState() => _CustomerEditorSheetState();
}

class _CustomerEditorSheetState extends State<_CustomerEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.customer?.fullName ?? '',
  );
  late final _phoneController = TextEditingController(
    text: widget.customer?.phone ?? '',
  );
  late final _addressController = TextEditingController(
    text: widget.customer?.address ?? '',
  );
  late final _familyController = TextEditingController(
    text: widget.customer?.familyGroupId ?? '',
  );
  late final _notesController = TextEditingController(
    text: widget.customer?.notes ?? '',
  );
  late String _gender = widget.customer?.gender ?? 'male';
  late String _habit = widget.customer?.habitTag ?? 'normal';
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _familyController.dispose();
    _notesController.dispose();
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
        CustomerDraft(
          fullName: _nameController.text,
          phone: _phoneController.text,
          address: _addressController.text,
          familyGroupId: _familyController.text.trim().isEmpty
              ? null
              : _familyController.text.trim(),
          habitTag: _habit,
          gender: _gender,
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
        ),
      );
      if (mounted) Navigator.pop(context, true);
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.customer == null ? 'New Customer' : 'Edit Customer',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Full name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Name is required'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(labelText: 'Address'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _familyController,
                decoration: const InputDecoration(
                  labelText: 'Family group (optional)',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _gender,
                decoration: const InputDecoration(labelText: 'Customer type'),
                items: const [
                  DropdownMenuItem(value: 'male', child: Text('Gents')),
                  DropdownMenuItem(value: 'female', child: Text('Ladies')),
                  DropdownMenuItem(value: 'kids', child: Text('Kids')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _gender = value);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _habit,
                decoration: const InputDecoration(labelText: 'Habit tag'),
                items: const [
                  DropdownMenuItem(value: 'normal', child: Text('Regular')),
                  DropdownMenuItem(value: 'vip', child: Text('VIP')),
                  DropdownMenuItem(
                    value: 'advance_only',
                    child: Text('Advance only'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _habit = value);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Notes'),
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving…' : 'Save Customer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
