import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inventoryState = ref.watch(inventoryItemsProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showEditor(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Stock Item'),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: Column(
            children: [
              const ShopHeader(title: 'Inventory & Supplies'),
              const SizedBox(height: 14),
              Expanded(
                child: inventoryState.when(
                  data: (items) {
                    final lowStock = items
                        .where(
                          (item) => item.stockQty <= item.lowStockThreshold,
                        )
                        .toList();
                    return Column(
                      children: [
                        if (lowStock.isNotEmpty) ...[
                          _LowStockBanner(count: lowStock.length),
                          const SizedBox(height: 12),
                        ],
                        Expanded(
                          child: items.isEmpty
                              ? const Center(
                                  child: Text(
                                    'No inventory items yet. Add fabric, buttons, lace, or other supplies.',
                                    textAlign: TextAlign.center,
                                  ),
                                )
                              : ListView.separated(
                                  padding: const EdgeInsets.only(bottom: 84),
                                  itemCount: items.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    final item = items[index];
                                    return _InventoryCard(
                                      item: item,
                                      onEdit: () => _showEditor(context, item),
                                      onArchive: () =>
                                          _archive(context, ref, item),
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  },
                  error: (error, _) =>
                      Center(child: Text('Could not load inventory: $error')),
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

  Future<void> _showEditor(BuildContext context, [InventoryItem? item]) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _InventoryEditorSheet(item: item),
    );
  }

  Future<void> _archive(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item,
  ) async {
    final archive = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Archive ${item.name}?'),
        content: const Text('This hides the item without deleting its record.'),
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
      await ref.read(appRepositoryProvider).softDeleteInventoryItem(item.id);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not archive item: $error')),
        );
      }
    }
  }
}

class _LowStockBanner extends StatelessWidget {
  const _LowStockBanner({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2CC),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppColors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$count item${count == 1 ? '' : 's'} at or below the low-stock threshold.',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _InventoryCard extends StatelessWidget {
  const _InventoryCard({
    required this.item,
    required this.onEdit,
    required this.onArchive,
  });

  final InventoryItem item;
  final VoidCallback onEdit;
  final VoidCallback onArchive;

  @override
  Widget build(BuildContext context) {
    final isLow = item.stockQty <= item.lowStockThreshold;
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: isLow
                    ? const Color(0xFFFFF2CC)
                    : AppColors.primarySoft,
                foregroundColor: isLow ? AppColors.accent : AppColors.primary,
                child: Icon(_categoryIcon(item.category)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      '${_categoryName(item.category)} · Rs. ${_amount(item.costPrice)} cost / ${item.unit}',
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
          const Divider(height: 20),
          Row(
            children: [
              const Expanded(child: Text('Available stock')),
              Text(
                '${_amount(item.stockQty)} ${item.unit}',
                style: TextStyle(
                  color: isLow ? AppColors.danger : AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 12),
              Text('Min ${_amount(item.lowStockThreshold)}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _InventoryEditorSheet extends ConsumerStatefulWidget {
  const _InventoryEditorSheet({this.item});

  final InventoryItem? item;

  @override
  ConsumerState<_InventoryEditorSheet> createState() =>
      _InventoryEditorSheetState();
}

class _InventoryEditorSheetState extends ConsumerState<_InventoryEditorSheet> {
  late final _nameController = TextEditingController(
    text: widget.item?.name ?? '',
  );
  late final _stockController = TextEditingController(
    text: (widget.item?.stockQty ?? 0).toString(),
  );
  late final _unitController = TextEditingController(
    text: widget.item?.unit ?? 'piece',
  );
  late final _costController = TextEditingController(
    text: (widget.item?.costPrice ?? 0).toString(),
  );
  late final _saleController = TextEditingController(
    text: (widget.item?.salePrice ?? 0).toString(),
  );
  late final _thresholdController = TextEditingController(
    text: (widget.item?.lowStockThreshold ?? 5).toString(),
  );
  late String _category = widget.item?.category ?? 'fabric';
  bool _saving = false;

  static const _categories = [
    'fabric',
    'lace',
    'button',
    'zip',
    'bukram',
    'thread',
    'other',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _stockController.dispose();
    _unitController.dispose();
    _costController.dispose();
    _saleController.dispose();
    _thresholdController.dispose();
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
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.item == null ? 'Add Stock Item' : 'Edit Stock Item',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Item name'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final category in _categories)
                  DropdownMenuItem(
                    value: category,
                    child: Text(_categoryName(category)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _category = value);
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _stockController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Stock qty'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _unitController,
                    decoration: const InputDecoration(labelText: 'Unit'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _costController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Cost price'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _saleController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Sale price'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _thresholdController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Low-stock alert threshold',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving…' : 'Save Item'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final stock = double.tryParse(_stockController.text);
    final cost = double.tryParse(_costController.text);
    final sale = double.tryParse(_saleController.text);
    final threshold = double.tryParse(_thresholdController.text);
    if (_nameController.text.trim().isEmpty ||
        stock == null ||
        cost == null ||
        sale == null ||
        threshold == null ||
        stock < 0 ||
        cost < 0 ||
        sale < 0 ||
        threshold < 0 ||
        _unitController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a name and non-negative stock/prices/threshold.',
          ),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(appRepositoryProvider)
          .saveInventoryItem(
            InventoryDraft(
              name: _nameController.text,
              category: _category,
              stockQty: stock,
              unit: _unitController.text.trim(),
              costPrice: cost,
              salePrice: sale,
              lowStockThreshold: threshold,
            ),
            id: widget.item?.id,
          );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save stock item: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

IconData _categoryIcon(String category) => switch (category) {
  'fabric' => Icons.texture,
  'lace' => Icons.auto_awesome,
  'button' => Icons.radio_button_checked,
  'zip' => Icons.linear_scale,
  'thread' => Icons.all_inclusive,
  _ => Icons.inventory_2_outlined,
};

String _categoryName(String category) => switch (category) {
  'fabric' => 'Fabric',
  'lace' => 'Lace',
  'button' => 'Buttons',
  'zip' => 'Zips',
  'bukram' => 'Bukram',
  'thread' => 'Thread',
  _ => 'Other',
};

String _amount(num amount) => amount
    .toStringAsFixed(0)
    .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',');
