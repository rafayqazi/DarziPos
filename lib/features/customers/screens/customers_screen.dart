import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  String _filter = 'All';
  String _query = '';

  static const _customers = [
    _Customer(
      name: 'Muhammad Bilal',
      code: 'C-104',
      phone: '0300-4829104',
      lastOrder: '24 Dec 2026',
      balance: 2000,
      habit: 'VIP',
      gender: 'Gents',
    ),
    _Customer(
      name: 'Sanaullah Khan',
      code: 'C-052',
      phone: '0333-9182301',
      lastOrder: '19 Dec 2026',
      balance: 0,
      habit: 'Repeat',
      gender: 'Gents',
    ),
    _Customer(
      name: 'Ayesha Siddiqua',
      code: 'C-112',
      phone: '0345-6120984',
      lastOrder: '26 Dec 2026',
      balance: 3800,
      habit: 'Normal',
      gender: 'Ladies',
    ),
    _Customer(
      name: 'Tariq Mahmood',
      code: 'C-089',
      phone: '0321-7741290',
      lastOrder: '28 Dec 2026',
      balance: 1500,
      habit: 'VIP',
      gender: 'Gents',
    ),
  ];

  List<_Customer> get _visibleCustomers {
    final query = _query.trim().toLowerCase();
    return _customers.where((customer) {
      final matchesQuery =
          query.isEmpty ||
          customer.name.toLowerCase().contains(query) ||
          customer.phone.toLowerCase().contains(query) ||
          customer.code.toLowerCase().contains(query);
      final matchesFilter = switch (_filter) {
        'With Balance Due' => customer.balance > 0,
        'VIP / Repeat' => customer.habit == 'VIP' || customer.habit == 'Repeat',
        'Gents' => customer.gender == 'Gents',
        'Ladies' => customer.gender == 'Ladies',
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
    final filters = [
      'All (248)',
      'With Balance Due',
      'VIP / Repeat',
      'Gents',
      'Ladies',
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
                              _filter ==
                              (option == 'All (248)' ? 'All' : option),
                          onSelected: (_) {
                            setState(
                              () => _filter = option == 'All (248)'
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
                child: _visibleCustomers.isEmpty
                    ? const Center(
                        child: Text('No customers match your search.'),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.only(bottom: 88),
                        itemCount: _visibleCustomers.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final customer = _visibleCustomers[index];
                          return _CustomerCard(customer: customer);
                        },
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
      builder: (context) => const _AddCustomerSheet(),
    );
    if (!context.mounted || added != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Customer form is ready to connect to local storage.'),
      ),
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({required this.customer});

  final _Customer customer;

  @override
  Widget build(BuildContext context) {
    final initials = customer.name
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
                      customer.name,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      customer.code,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: const Color(0xFF66736B)),
                    ),
                    if (customer.habit == 'VIP')
                      const StatusPill('VIP', color: AppColors.accent),
                  ],
                ),
                const SizedBox(height: 4),
                Text(customer.phone),
                Text(
                  'Last order: ${customer.lastOrder}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 7),
                StatusPill(
                  customer.balance > 0
                      ? 'Due: Rs. ${_formatAmount(customer.balance)}'
                      : 'Clear',
                  color: customer.balance > 0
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
                tooltip: 'Call ${customer.name}',
                onPressed: () => _showContactMessage(context, 'Call'),
                icon: const Icon(Icons.call_outlined),
              ),
              IconButton.filledTonal(
                tooltip: 'WhatsApp ${customer.name}',
                onPressed: () => _showContactMessage(context, 'WhatsApp'),
                icon: const Icon(Icons.chat_outlined),
              ),
            ],
          ),
          IconButton(
            tooltip: 'Create order for ${customer.name}',
            onPressed: () => context.push('/orders/new'),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  void _showContactMessage(BuildContext context, String method) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$method action will use the saved customer phone.'),
      ),
    );
  }

  String _formatAmount(int amount) => amount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
}

class _AddCustomerSheet extends StatefulWidget {
  const _AddCustomerSheet();

  @override
  State<_AddCustomerSheet> createState() => _AddCustomerSheetState();
}

class _AddCustomerSheetState extends State<_AddCustomerSheet> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('New Customer', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Full name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone number'),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: _nameController.text.trim().isEmpty
                ? null
                : () => Navigator.pop(context, true),
            child: const Text('Save Customer'),
          ),
        ],
      ),
    );
  }
}

class _Customer {
  const _Customer({
    required this.name,
    required this.code,
    required this.phone,
    required this.lastOrder,
    required this.balance,
    required this.habit,
    required this.gender,
  });

  final String name;
  final String code;
  final String phone;
  final String lastOrder;
  final int balance;
  final String habit;
  final String gender;
}
