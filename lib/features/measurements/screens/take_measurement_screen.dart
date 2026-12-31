import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/screen_components.dart';

class TakeMeasurementScreen extends StatefulWidget {
  const TakeMeasurementScreen({super.key});

  @override
  State<TakeMeasurementScreen> createState() => _TakeMeasurementScreenState();
}

class _TakeMeasurementScreenState extends State<TakeMeasurementScreen> {
  String _unit = 'Inches';
  String _template = 'Shalwar Kameez';
  String _voiceNote = '0:04 • Ban thora loose rakhna';
  final Map<String, String> _styles = {
    'Collar': 'Ban',
    'Pocket': 'Side',
    'Fitting': 'Normal',
    'Daman': 'Round',
  };
  final _measurements = const [
    ('Lambai (Length)', '40.5'),
    ('Teera (Shoulder)', '18.5'),
    ('Bazu (Sleeve)', '24.0'),
    ('Chaati (Chest)', '42.0'),
    ('Kamar (Waist)', '38.5'),
    ('Daman', '23.0'),
    ('Gala (Collar/Ban)', '16.0'),
    ('Cuff', '9.5'),
    ('Shalwar', '39.5'),
    ('Pancha', '7.5'),
    ('Aasan', '15.5'),
    ('Ghera', '22.0'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Measurement form is ready to save locally.'),
                ),
              );
              context.pop();
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save Measurement'),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Take Measurement (Naap)',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const Text('Muhammad Bilal • C-104'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                runSpacing: 8,
                spacing: 10,
                children: [
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'Inches', label: Text('Inches')),
                      ButtonSegment(value: 'cm', label: Text('cm')),
                    ],
                    selected: {_unit},
                    onSelectionChanged: (value) =>
                        setState(() => _unit = value.first),
                  ),
                  OutlineAction(
                    icon: Icons.content_copy,
                    label: 'Copy Old Naap',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Previous measurement copied.'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final option in [
                      'Shalwar Kameez',
                      'Kurta',
                      'Waistcoat',
                      'Coat',
                      'Pant',
                      'Ladies Suit',
                      'Jubba',
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(option),
                          selected: _template == option,
                          onSelected: (_) => setState(() => _template = option),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeading('Measurements (Naap)'),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 640 ? 3 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _measurements.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: 82,
                    ),
                    itemBuilder: (context, index) {
                      final (label, value) = _measurements[index];
                      return TextFormField(
                        initialValue: value,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: label,
                          suffixText: _unit == 'cm' ? 'cm' : 'in',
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
                      choices: const ['Ban', 'Half-Ban', 'Shirt Collar'],
                      selected: _styles['Collar']!,
                      onSelected: (value) =>
                          setState(() => _styles['Collar'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Pocket',
                      choices: const ['Front', 'Side', 'Double'],
                      selected: _styles['Pocket']!,
                      onSelected: (value) =>
                          setState(() => _styles['Pocket'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Fitting',
                      choices: const ['Normal', 'Slim', 'Loose'],
                      selected: _styles['Fitting']!,
                      onSelected: (value) =>
                          setState(() => _styles['Fitting'] = value),
                    ),
                    const Divider(height: 24),
                    _ChoiceRow(
                      label: 'Daman',
                      choices: const ['Round', 'Square'],
                      selected: _styles['Daman']!,
                      onSelected: (value) =>
                          setState(() => _styles['Daman'] = value),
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
                  for (final warning in [
                    'Left shoulder down',
                    'Round back',
                    'Loose belly',
                    'Short neck',
                  ])
                    FilterChip(
                      label: Text(warning),
                      selected: warning == 'Left shoulder down',
                      onSelected: (_) {},
                      avatar: const Icon(Icons.warning_amber_rounded, size: 18),
                    ),
                ],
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
                ],
              ),
              const SizedBox(height: 10),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    IconButton.filled(
                      onPressed: () => setState(
                        () => _voiceNote = _voiceNote == 'Tap to record'
                            ? '0:04 • Ban thora loose rakhna'
                            : 'Tap to record',
                      ),
                      icon: const Icon(Icons.mic),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_voiceNote)),
                    IconButton(
                      tooltip: 'Play voice note',
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow),
                    ),
                    IconButton(
                      tooltip: 'Delete voice note',
                      onPressed: () =>
                          setState(() => _voiceNote = 'Tap to record'),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAttachmentMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Attachment picker will save files offline.'),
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
