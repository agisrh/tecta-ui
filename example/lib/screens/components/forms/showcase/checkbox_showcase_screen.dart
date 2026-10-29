import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class CheckboxShowcasePage extends StatefulWidget {
  const CheckboxShowcasePage({super.key});

  @override
  State<CheckboxShowcasePage> createState() => _CheckboxShowcasePageState();
}

class _CheckboxShowcasePageState extends State<CheckboxShowcasePage> {
  // State variables for various checkboxes
  bool? _basicUnchecked = false;
  bool? _basicChecked = true;
  bool? _basicIndeterminate;

  bool? _sizeMedium = true;
  bool? _sizeSmall = true;

  bool? _placementTop = false;
  bool? _placementStart = false;
  bool? _placementBottom = false;
  bool? _placementEnd = false;

  bool? _customRound = true;
  bool? _customThick = true;
  bool? _customColor = true;
  bool? _customSizeSpacing = true;

  bool _buttonStyleSelected1 = false;
  bool _buttonStyleSelected2 = true;

  static final List<Color> _colors = [
    TcColors.primaryMain,
    TcColors.secondaryMain,
    TcColors.infoMain,
    TcColors.successMain,
    TcColors.warningMain,
    TcColors.errorMain,
  ];

  final Map<Color, bool?> _colorsChecked = {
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
                'Checkbox',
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
            title: 'Basic Checkboxes',
            note: 'TcCheckbox supports checked, unchecked, and indeterminate (null) states, along with standard interactive and disabled variations.',
            code: '''// Basic states
TcCheckbox(
  value: _basicUnchecked,
  onChanged: (val) => setState(() => _basicUnchecked = val),
)

TcCheckbox(
  value: _basicChecked,
  onChanged: (val) => setState(() => _basicChecked = val),
)

TcCheckbox(
  value: null, // Indeterminate
  onChanged: (val) => {},
)

// Disabled
const TcCheckbox(
  value: true,
  onChanged: null,
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: [
                TcCheckbox(
                  value: _basicUnchecked,
                  onChanged: (val) => setState(() => _basicUnchecked = val),
                ),
                TcCheckbox(
                  value: _basicChecked,
                  onChanged: (val) => setState(() => _basicChecked = val),
                ),
                TcCheckbox(
                  value: _basicIndeterminate,
                  onChanged: (val) => setState(() => _basicIndeterminate = val),
                ),
                const TcCheckbox(
                  value: false,
                  onChanged: null,
                ),
                const TcCheckbox(
                  value: true,
                  onChanged: null,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Sizes',
            note: 'TcCheckbox is available in medium and small size options to fit into different density requirements.',
            code: '''TcCheckbox(
  value: _sizeMedium,
  size: TcCheckboxSize.medium,
  label: 'Medium Size',
  onChanged: (val) => setState(() => _sizeMedium = val),
)

TcCheckbox(
  value: _sizeSmall,
  size: TcCheckboxSize.small,
  label: 'Small Size',
  onChanged: (val) => setState(() => _sizeSmall = val),
)''',
            overview: Row(
              children: [
                TcCheckbox(
                  value: _sizeMedium,
                  onChanged: (val) => setState(() => _sizeMedium = val),
                  size: TcCheckboxSize.medium,
                  label: 'Medium',
                ),
                const SizedBox(width: 32),
                TcCheckbox(
                  value: _sizeSmall,
                  onChanged: (val) => setState(() => _sizeSmall = val),
                  size: TcCheckboxSize.small,
                  label: 'Small',
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Button Style Checkbox',
            note: 'A button-like checkbox target. Perfect for multi-selection layout cards, configuration panels, or modern filter flows.',
            code: '''// Layout Checkbox like an interactive button
InkWell(
  onTap: () => setState(() => _buttonStyle = !_buttonStyle),
  borderRadius: BorderRadius.circular(10.0),
  child: AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    decoration: BoxDecoration(
      color: _buttonStyle 
          ? TcColors.primaryMain.withValues(alpha: 0.08) 
          : Colors.transparent,
      border: Border.all(
        color: _buttonStyle ? TcColors.primaryMain : TcColors.grey300,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(10.0),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          _buttonStyle ? Icons.check_box_outlined : Icons.check_box_outline_blank,
          color: _buttonStyle ? TcColors.primaryMain : TcColors.grey500,
        ),
        const SizedBox(width: 10.0),
        Text('Option'),
      ],
    ),
  ),
)''',
            overview: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                InkWell(
                  onTap: () => setState(() => _buttonStyleSelected1 = !_buttonStyleSelected1),
                  borderRadius: BorderRadius.circular(10.0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                    decoration: BoxDecoration(
                      color: _buttonStyleSelected1
                          ? TcColors.primaryMain.withValues(alpha: isDark ? 0.12 : 0.08)
                          : (isDark ? Colors.white.withValues(alpha: 0.04) : Colors.white),
                      border: Border.all(
                        color: _buttonStyleSelected1
                            ? TcColors.primaryMain
                            : (isDark ? Colors.white.withValues(alpha: 0.1) : TcColors.grey300),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _buttonStyleSelected1 ? Icons.check_box_outlined : Icons.check_box_outline_blank,
                          color: _buttonStyleSelected1 ? TcColors.primaryMain : TcColors.grey500,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Standard Option',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: _buttonStyleSelected1 ? FontWeight.w700 : FontWeight.w500,
                            color: _buttonStyleSelected1
                                ? TcColors.primaryMain
                                : (isDark ? Colors.white70 : TcColors.grey800),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _buttonStyleSelected2 = !_buttonStyleSelected2),
                  borderRadius: BorderRadius.circular(10.0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                    decoration: BoxDecoration(
                      color: _buttonStyleSelected2
                          ? TcColors.primaryMain.withValues(alpha: isDark ? 0.12 : 0.08)
                          : (isDark ? Colors.white.withValues(alpha: 0.04) : Colors.white),
                      border: Border.all(
                        color: _buttonStyleSelected2
                            ? TcColors.primaryMain
                            : (isDark ? Colors.white.withValues(alpha: 0.1) : TcColors.grey300),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _buttonStyleSelected2 ? Icons.check_box_outlined : Icons.check_box_outline_blank,
                          color: _buttonStyleSelected2 ? TcColors.primaryMain : TcColors.grey500,
                          size: 18,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Selected Option',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: _buttonStyleSelected2 ? FontWeight.w700 : FontWeight.w500,
                            color: _buttonStyleSelected2
                                ? TcColors.primaryMain
                                : (isDark ? Colors.white70 : TcColors.grey800),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Label Placement',
            note: 'Configure where the label text is placed relative to the checkbox (top, start, bottom, end).',
            code: '''TcCheckbox(
  value: _placementStart,
  label: 'Start Placement',
  labelPlacement: TcCheckboxLabelPlacement.start,
  onChanged: (val) => {},
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: [
                TcCheckbox(
                  value: _placementTop,
                  onChanged: (val) => setState(() => _placementTop = val),
                  label: 'Top',
                  labelPlacement: TcCheckboxLabelPlacement.top,
                ),
                TcCheckbox(
                  value: _placementStart,
                  onChanged: (val) => setState(() => _placementStart = val),
                  label: 'Start',
                  labelPlacement: TcCheckboxLabelPlacement.start,
                ),
                TcCheckbox(
                  value: _placementBottom,
                  onChanged: (val) => setState(() => _placementBottom = val),
                  label: 'Bottom',
                  labelPlacement: TcCheckboxLabelPlacement.bottom,
                ),
                TcCheckbox(
                  value: _placementEnd,
                  onChanged: (val) => setState(() => _placementEnd = val),
                  label: 'End',
                  labelPlacement: TcCheckboxLabelPlacement.end,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Custom Styles',
            note: 'Override border radius, border thickness, colors, and specific dimensions freely to align with custom branding guidelines.',
            code: '''TcCheckbox(
  value: _customRound,
  borderRadiusOverride: 50.0, // Circle
  label: 'Rounded (Circle)',
  onChanged: (val) => {},
)

TcCheckbox(
  value: _customColor,
  activeBgColorOverride: Colors.amber,
  activeBorderColorOverride: Colors.orange,
  checkMarkColorOverride: Colors.black,
  label: 'Amber Theme',
  onChanged: (val) => {},
)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              children: [
                TcCheckbox(
                  value: _customRound,
                  onChanged: (val) => setState(() => _customRound = val),
                  borderRadiusOverride: 50.0,
                  label: 'Rounded',
                ),
                TcCheckbox(
                  value: _customThick,
                  onChanged: (val) => setState(() => _customThick = val),
                  borderWidthOverride: 3.0,
                  color: TcColors.errorMain,
                  label: 'Thick Border',
                ),
                TcCheckbox(
                  value: _customColor,
                  onChanged: (val) => setState(() => _customColor = val),
                  activeBgColorOverride: Colors.amber,
                  activeBorderColorOverride: Colors.orange,
                  checkMarkColorOverride: Colors.black,
                  label: 'Custom Colors',
                ),
                TcCheckbox(
                  value: _customSizeSpacing,
                  onChanged: (val) => setState(() => _customSizeSpacing = val),
                  boxSizeOverride: 28.0,
                  iconSizeOverride: 20.0,
                  spacingOverride: 16.0,
                  color: TcColors.infoMain,
                  label: 'Custom Size',
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Color Palettes',
            note: 'TcCheckbox is fully integrated with semantic theme color palettes including Primary, Secondary, Info, Success, Warning, and Error.',
            code: '''TcCheckbox(
  value: true,
  color: TcColors.successMain,
  label: 'Success Color',
  onChanged: (val) => {},
)''',
            overview: Wrap(
              spacing: 20,
              runSpacing: 16,
              children: _colors.map((col) {
                return TcCheckbox(
                  value: _colorsChecked[col],
                  onChanged: (val) => setState(() => _colorsChecked[col] = val),
                  color: col,
                  label: _getColorName(col),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
