import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class RadioShowcasePage extends StatefulWidget {
  const RadioShowcasePage({super.key});

  @override
  State<RadioShowcasePage> createState() => _RadioShowcasePageState();
}

class _RadioShowcasePageState extends State<RadioShowcasePage> {
  String _basicVal = 'A';
  String _sizeVal = 'medium';
  String _placementVal = 'top';
  Color _colorVal = TcColors.primaryMain;

  static final List<Color> _colors = [
    TcColors.primaryMain,
    TcColors.secondaryMain,
    TcColors.infoMain,
    TcColors.successMain,
    TcColors.warningMain,
    TcColors.errorMain,
  ];

  String _getColorName(Color color) {
    if (color == TcColors.primaryMain) return 'Primary';
    if (color == TcColors.secondaryMain) return 'Secondary';
    if (color == TcColors.infoMain) return 'Info';
    if (color == TcColors.successMain) return 'Success';
    if (color == TcColors.warningMain) return 'Warning';
    if (color == TcColors.errorMain) return 'Error';
    return 'Custom';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Radio Button',
                style: TcTypography.h4.copyWith(
                  color: isDark ? Colors.white : TcColors.grey800,
                ),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  color: theme.dividerColor,
                  height: 1.0,
                ),
              ),
            ),
      body: ShowcasePageLayout(
        sections: [
          ShowcaseSection(
            title: 'Basic Radios',
            note: 'TcRadio is used for single selection flows. Selecting a radio button automatically deselects other choices in the group.',
            code: '''TcRadio<String>(
  value: 'A',
  groupValue: _selectedValue,
  onChanged: (val) => setState(() => _selectedValue = val!),
)''',
            overview: Row(
              children: [
                TcRadio<String>(
                  value: 'A',
                  groupValue: _basicVal,
                  color: TcColors.successMain,
                  label: 'Option A',
                  onChanged: (v) => setState(() => _basicVal = v!),
                ),
                const SizedBox(width: 24),
                TcRadio<String>(
                  value: 'B',
                  groupValue: _basicVal,
                  color: TcColors.successMain,
                  label: 'Option B',
                  onChanged: (v) => setState(() => _basicVal = v!),
                ),
                const SizedBox(width: 24),
                TcRadio<String>(
                  value: 'C',
                  groupValue: _basicVal,
                  color: TcColors.successMain,
                  label: 'Option C',
                  onChanged: (v) => setState(() => _basicVal = v!),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Sizes',
            note: 'TcRadio supports small and medium sizing classes to fit into compact forms or lists.',
            code: '''TcRadio<String>(
  value: 'small',
  size: TcRadioSize.small,
  label: 'Small',
  groupValue: _val,
  onChanged: (v) => {},
)''',
            overview: Row(
              children: [
                TcRadio<String>(
                  value: 'medium',
                  groupValue: _sizeVal,
                  label: 'Medium',
                  size: TcRadioSize.medium,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _sizeVal = v!),
                ),
                const SizedBox(width: 32),
                TcRadio<String>(
                  value: 'small',
                  groupValue: _sizeVal,
                  label: 'Small',
                  size: TcRadioSize.small,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _sizeVal = v!),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Label Placement',
            note: 'Arrange label layout placement options (top, start, bottom, end) relative to the radio circular boundary control.',
            code: '''TcRadio<String>(
  value: 'start',
  label: 'Start Label',
  labelPlacement: TcRadioLabelPlacement.start,
  groupValue: _val,
  onChanged: (v) => {},
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: [
                TcRadio<String>(
                  value: 'top',
                  groupValue: _placementVal,
                  label: 'Top',
                  labelPlacement: TcRadioLabelPlacement.top,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _placementVal = v!),
                ),
                TcRadio<String>(
                  value: 'start',
                  groupValue: _placementVal,
                  label: 'Start',
                  labelPlacement: TcRadioLabelPlacement.start,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _placementVal = v!),
                ),
                TcRadio<String>(
                  value: 'bottom',
                  groupValue: _placementVal,
                  label: 'Bottom',
                  labelPlacement: TcRadioLabelPlacement.bottom,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _placementVal = v!),
                ),
                TcRadio<String>(
                  value: 'end',
                  groupValue: _placementVal,
                  label: 'End',
                  labelPlacement: TcRadioLabelPlacement.end,
                  color: TcColors.successMain,
                  onChanged: (v) => setState(() => _placementVal = v!),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Semantic Colors',
            note: 'Customize background indicator ring highlight tones using semantic layout tokens.',
            code: '''TcRadio<Color>(
  value: TcColors.primaryMain,
  color: TcColors.primaryMain,
  groupValue: _color,
  onChanged: (v) => {},
)''',
            overview: Wrap(
              spacing: 20,
              runSpacing: 16,
              children: _colors.map((col) {
                return TcRadio<Color>(
                  value: col,
                  groupValue: _colorVal,
                  color: col,
                  label: _getColorName(col),
                  onChanged: (v) => setState(() => _colorVal = v!),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
