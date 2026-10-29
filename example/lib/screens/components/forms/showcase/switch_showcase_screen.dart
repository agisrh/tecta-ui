import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class SwitchShowcasePage extends StatefulWidget {
  const SwitchShowcasePage({super.key});

  @override
  State<SwitchShowcasePage> createState() => _SwitchShowcasePageState();
}

class _SwitchShowcasePageState extends State<SwitchShowcasePage> {
  bool _basicActive = true;
  bool _basicInactive1 = false;
  bool _basicInactive2 = false;
  bool _basicDefaultActive = true;

  bool _sizeSmall = false;
  bool _sizeMedium = false;

  bool _placementTop = false;
  bool _placementStart = false;
  bool _placementBottom = false;
  bool _placementEnd = false;

  static final List<Color> _colors = [
    TcColors.primaryMain,
    TcColors.secondaryMain,
    TcColors.infoMain,
    TcColors.successMain,
    TcColors.warningMain,
    TcColors.errorMain,
  ];

  final Map<Color, bool> _colorsActive = {
    TcColors.primaryMain: true,
    TcColors.secondaryMain: true,
    TcColors.infoMain: true,
    TcColors.successMain: true,
    TcColors.warningMain: true,
    TcColors.errorMain: true,
  };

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
                'Switch',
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
            title: 'Basic Switches',
            note: 'TcSwitch represents a binary toggle selector with responsive animations. Supports active, inactive, and disabled variations.',
            code: '''// Basic toggles
TcSwitch(
  value: _active,
  color: TcColors.successMain,
  onChanged: (val) => setState(() => _active = val),
)

// Disabled
const TcSwitch(
  value: true,
  onChanged: null,
)''',
            overview: Row(
              children: [
                TcSwitch(
                  value: _basicActive,
                  color: TcColors.successMain,
                  onChanged: (val) => setState(() => _basicActive = val),
                ),
                const SizedBox(width: 16),
                TcSwitch(
                  value: _basicInactive1,
                  color: TcColors.successMain,
                  onChanged: (val) => setState(() => _basicInactive1 = val),
                ),
                const SizedBox(width: 16),
                TcSwitch(
                  value: _basicInactive2,
                  color: TcColors.successMain,
                  onChanged: (val) => setState(() => _basicInactive2 = val),
                ),
                const SizedBox(width: 16),
                const TcSwitch(
                  value: true,
                  color: TcColors.successMain,
                  onChanged: null,
                ),
                const SizedBox(width: 16),
                TcSwitch(
                  value: _basicDefaultActive,
                  color: TcColors.grey800,
                  onChanged: (val) => setState(() => _basicDefaultActive = val),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Sizes',
            note: 'TcSwitch comes in small and medium sizes to handle different spatial density requirements.',
            code: '''TcSwitch(
  value: _small,
  size: TcSwitchSize.small,
  label: 'Small',
  onChanged: (val) => setState(() => _small = val),
)''',
            overview: Row(
              children: [
                TcSwitch(
                  value: _sizeSmall,
                  label: 'Small',
                  size: TcSwitchSize.small,
                  onChanged: (val) => setState(() => _sizeSmall = val),
                ),
                const SizedBox(width: 24),
                TcSwitch(
                  value: _sizeMedium,
                  label: 'Medium',
                  size: TcSwitchSize.medium,
                  onChanged: (val) => setState(() => _sizeMedium = val),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Label Placement',
            note: 'Easily adjust the layout placement of labels in relation to the switch control (top, bottom, start, end).',
            code: '''TcSwitch(
  value: _placement,
  label: 'Label',
  labelPlacement: TcSwitchLabelPlacement.start,
  onChanged: (val) => {},
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: [
                TcSwitch(
                  value: _placementTop,
                  label: 'Top',
                  labelPlacement: TcSwitchLabelPlacement.top,
                  onChanged: (val) => setState(() => _placementTop = val),
                ),
                TcSwitch(
                  value: _placementStart,
                  label: 'Start',
                  labelPlacement: TcSwitchLabelPlacement.start,
                  onChanged: (val) => setState(() => _placementStart = val),
                ),
                TcSwitch(
                  value: _placementBottom,
                  label: 'Bottom',
                  labelPlacement: TcSwitchLabelPlacement.bottom,
                  onChanged: (val) => setState(() => _placementBottom = val),
                ),
                TcSwitch(
                  value: _placementEnd,
                  label: 'End',
                  labelPlacement: TcSwitchLabelPlacement.end,
                  onChanged: (val) => setState(() => _placementEnd = val),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Semantic Colors',
            note: 'Integrates natively with design system color tokens like Primary, Secondary, Info, Success, Warning, and Error.',
            code: '''TcSwitch(
  value: true,
  color: TcColors.warningMain,
  label: 'Warning Option',
  onChanged: (val) => {},
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: _colors.map((col) {
                return TcSwitch(
                  value: _colorsActive[col]!,
                  color: col,
                  label: _getColorName(col),
                  onChanged: (val) => setState(() => _colorsActive[col] = val),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
