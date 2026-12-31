import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/app_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class TakeMeasurementScreen extends ConsumerStatefulWidget {
  const TakeMeasurementScreen({super.key, this.customerId});

  final String? customerId;

  @override
  ConsumerState<TakeMeasurementScreen> createState() =>
      _TakeMeasurementScreenState();
}

class _TakeMeasurementScreenState extends ConsumerState<TakeMeasurementScreen> {
  final Map<String, TextEditingController> _controllers = {};
  final Set<String> _postureFlags = {};
  final _fabricGazController = TextEditingController();
  final _notesController = TextEditingController();
  final Map<String, String> _styles = {
    'collar': 'Ban',
    'pocket': 'Side',
    'daman': 'Round',
    'fitting': 'Normal',
  };
  final _profileController = TextEditingController(text: 'Regular Fit');
  String? _customerId;
  String? _templateId;
  String _unit = 'inch';
  bool _isShrunk = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _customerId = widget.customerId;
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _fabricGazController.dispose();
    _notesController.dispose();
    _profileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customersState = ref.watch(customersProvider);
    final templatesState = ref.watch(measurementTemplatesProvider);
    final customers = customersState.value ?? const <CustomerSummary>[];
    if (customers.every((row) => row.customer.id != _customerId)) {
      _customerId = customers.length == 1 ? customers.first.customer.id : null;
    }
    final templates = templatesState.value ?? const <MeasurementTemplate>[];
    final selectedTemplate =
        templates.where((row) {
          return row.id == _templateId;
        }).firstOrNull ??
        templates
            .where((row) => row.garmentName == 'Male Shalwar Kameez')
            .firstOrNull ??
        templates.firstOrNull;
    if (selectedTemplate != null && selectedTemplate.id != _templateId) {
      _templateId = selectedTemplate.id;
      _replaceControllers(_fields(selectedTemplate));
    }
    final fields = selectedTemplate == null
        ? const <Map<String, dynamic>>[]
        : _fields(selectedTemplate);

    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: _saving || selectedTemplate == null
                ? null
                : () => _save(selectedTemplate),
            icon: const Icon(Icons.save_outlined),
            label: Text(_saving ? 'Saving…' : 'Save Measurement'),
          ),
        ),
      ),
      body: SafeArea(
        child: ScreenContent(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Go back',
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      'Take Measurement (Naap)',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _customerSelector(customersState, customers),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: selectedTemplate?.id,
                      decoration: const InputDecoration(
                        labelText: 'Garment template',
                        prefixIcon: Icon(Icons.checkroom),
                      ),
                      items: [
                        for (final template in templates)
                          DropdownMenuItem(
                            value: template.id,
                            child: Text(
                              template.garmentName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (id) {
                        final template = templates
                            .where((row) => row.id == id)
                            .firstOrNull;
                        if (template == null) return;
                        setState(() {
                          _templateId = template.id;
                          _replaceControllers(_fields(template));
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'inch', label: Text('In')),
                      ButtonSegment(value: 'cm', label: Text('cm')),
                    ],
                    selected: {_unit},
                    onSelectionChanged: (value) =>
                        setState(() => _unit = value.first),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _profileController,
                decoration: const InputDecoration(
                  labelText: 'Profile name',
                  hintText: 'e.g. Eid 2027 Slim Fit',
                  prefixIcon: Icon(Icons.label_outline),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _customerId == null
                      ? null
                      : () => _copyOldMeasurement(fields),
                  icon: const Icon(Icons.content_copy),
                  label: const Text('Copy Old Naap'),
                ),
              ),
              const SectionHeading('Measurements (Naap)'),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 640 ? 3 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: fields.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: 82,
                    ),
                    itemBuilder: (context, index) {
                      final field = fields[index];
                      final key = field['key'] as String;
                      final label =
                          (field['labelRoman'] as String?) ??
                          (field['labelEn'] as String?) ??
                          key;
                      return TextField(
                        controller: _controllers[key],
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: label,
                          suffixText: _unit,
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              const SectionHeading('Style & Fitting Options'),
              SurfaceCard(
                child: Column(
                  children: [
                    _ChoiceRow(
                      label: 'Collar',
                      choices: const ['Ban', 'Half-Ban', 'Shirt'],
                      selected: _styles['collar']!,
                      onSelected: (value) =>
                          setState(() => _styles['collar'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Pocket',
                      choices: const ['Front', 'Side', 'Double'],
                      selected: _styles['pocket']!,
                      onSelected: (value) =>
                          setState(() => _styles['pocket'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Daman',
                      choices: const ['Round', 'Square'],
                      selected: _styles['daman']!,
                      onSelected: (value) =>
                          setState(() => _styles['daman'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Fitting',
                      choices: const ['Normal', 'Slim', 'Loose'],
                      selected: _styles['fitting']!,
                      onSelected: (value) =>
                          setState(() => _styles['fitting'] = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const SectionHeading('Fitting Alerts'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (key, label) in const [
                    ('left_shoulder_down', 'Left shoulder down'),
                    ('right_shoulder_down', 'Right shoulder down'),
                    ('round_back', 'Round back'),
                    ('loose_belly', 'Loose belly'),
                    ('short_neck', 'Short neck'),
                  ])
                    FilterChip(
                      label: Text(label),
                      selected: _postureFlags.contains(key),
                      onSelected: (selected) => setState(() {
                        if (selected) {
                          _postureFlags.add(key);
                        } else {
                          _postureFlags.remove(key);
                        }
                      }),
                      avatar: const Icon(Icons.warning_amber_rounded, size: 18),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              const SectionHeading('Fabric & Notes'),
              TextField(
                controller: _fabricGazController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Estimated fabric (gaz)',
                  prefixIcon: Icon(Icons.straighten),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Fabric already shrunk'),
                value: _isShrunk,
                onChanged: (value) => setState(() => _isShrunk = value),
              ),
              TextField(
                controller: _notesController,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Measurement notes',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeading('Attachments & Voice Note'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlineAction(
                    icon: Icons.add_a_photo_outlined,
                    label: 'Add Design Photo',
                    onPressed: () => _showAttachmentMessage(context),
                  ),
                  OutlineAction(
                    icon: Icons.document_scanner_outlined,
                    label: 'Scan Old Register',
                    onPressed: () => _showAttachmentMessage(context),
                  ),
                  OutlineAction(
                    icon: Icons.mic_none,
                    label: 'Record Voice Note',
                    onPressed: () => _showAttachmentMessage(context),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _customerSelector(
    AsyncValue<List<CustomerSummary>> state,
    List<CustomerSummary> customers,
  ) {
    return SurfaceCard(
      child: state.when(
        data: (_) => customers.isEmpty
            ? const Text('Add a customer before saving a measurement.')
            : DropdownButtonFormField<String>(
                isExpanded: true,
                initialValue: _customerId,
                decoration: const InputDecoration(
                  labelText: 'Customer',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                items: [
                  for (final summary in customers)
                    DropdownMenuItem(
                      value: summary.customer.id,
                      child: Text(
                        '${summary.customer.fullName} • ${summary.customer.customCode}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (id) => setState(() => _customerId = id),
              ),
        error: (error, _) => Text('Could not load customers: $error'),
        loading: () => const LinearProgressIndicator(),
      ),
    );
  }

  List<Map<String, dynamic>> _fields(MeasurementTemplate template) {
    final decoded = jsonDecode(template.fieldsJson);
    if (decoded is! List) return const [];
    return decoded.whereType<Map<String, dynamic>>().toList();
  }

  void _replaceControllers(List<Map<String, dynamic>> fields) {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _controllers
      ..clear()
      ..addEntries(
        fields.map((field) {
          final key = field['key'] as String;
          return MapEntry(key, TextEditingController());
        }),
      );
  }

  Future<void> _copyOldMeasurement(List<Map<String, dynamic>> fields) async {
    try {
      final measurement = await ref
          .read(appRepositoryProvider)
          .latestMeasurement(_customerId!);
      if (measurement == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('This customer has no saved Naap yet.'),
            ),
          );
        }
        return;
      }
      final values = jsonDecode(measurement.valuesJson);
      if (values is! Map<String, dynamic>) {
        throw const FormatException('Saved measurement values are invalid.');
      }
      final oldStyles = jsonDecode(measurement.designChoicesJson);
      final oldFlags = jsonDecode(measurement.postureFlagsJson);
      if (oldStyles is! Map<String, dynamic> || oldFlags is! List) {
        throw const FormatException(
          'Saved measurement fitting choices are invalid.',
        );
      }
      if (!mounted) return;
      setState(() {
        _unit = measurement.unit;
        _profileController.text = measurement.profileLabel;
        _notesController.text = measurement.notes ?? '';
        _fabricGazController.text =
            measurement.fabricGazEstimate?.toString() ?? '';
        _isShrunk = measurement.isShrunk;
        _postureFlags
          ..clear()
          ..addAll(oldFlags.whereType<String>());
        for (final field in fields) {
          final key = field['key'] as String;
          _controllers[key]?.text = values[key]?.toString() ?? '';
        }
        for (final entry in oldStyles.entries) {
          final value = entry.value;
          if (value is String && _styles.containsKey(entry.key)) {
            _styles[entry.key] = value;
          }
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Previous Naap copied into this form.')),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not copy previous Naap: $error')),
        );
      }
    }
  }

  Future<void> _save(MeasurementTemplate template) async {
    if (_customerId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Select a customer first.')));
      return;
    }
    final values = <String, double>{};
    for (final entry in _controllers.entries) {
      final text = entry.value.text.trim();
      if (text.isEmpty) continue;
      final value = double.tryParse(text);
      if (value == null || value <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Enter a valid measurement for ${entry.key}.'),
          ),
        );
        return;
      }
      values[entry.key] = value;
    }
    if (values.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter at least one measurement.')),
      );
      return;
    }
    final fabricGazText = _fabricGazController.text.trim();
    final fabricGaz = fabricGazText.isEmpty
        ? null
        : double.tryParse(fabricGazText);
    if (fabricGazText.isNotEmpty && (fabricGaz == null || fabricGaz <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid fabric estimate in gaz.')),
      );
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(appRepositoryProvider)
          .saveMeasurement(
            MeasurementDraft(
              customerId: _customerId!,
              templateId: template.id,
              profileLabel: _profileController.text.trim(),
              unit: _unit,
              values: values,
              postureFlags: _postureFlags.toList(),
              designChoices: _styles,
              fabricGazEstimate: fabricGaz,
              isShrunk: _isShrunk,
              notes: _notesController.text.trim(),
            ),
          );
      if (mounted) context.pop();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save measurement: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showAttachmentMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Media capture is not enabled yet; measurement values are saved offline.',
        ),
      ),
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.label,
    required this.choices,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final List<String> choices;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 7),
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            for (final choice in choices)
              ChoiceChip(
                label: Text(choice),
                selected: selected == choice,
                selectedColor: AppColors.primarySoft,
                onSelected: (_) => onSelected(choice),
              ),
          ],
        ),
      ],
    );
  }
}
