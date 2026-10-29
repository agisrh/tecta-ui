import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

import '../../../../utils/showcase_section.dart';
import '../../../../utils/showcase_page_layout.dart';

class ColorsShowcasePage extends StatelessWidget {
  const ColorsShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Colors',
                style: TcTypography.h4.copyWith(
                  color: TcColors.grey800,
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
            title: 'Primary (Deep Blue)',
            note:
                'Always use TcColors tokens instead of hardcoded hex values. This ensures your UI responds correctly to theme changes and future palette updates across the entire design system.',
            code: '''// Accessing Primary Colors
Container(
  color: TcColors.primaryMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.primaryLighter,
                  'FFE6EDFA',
                  TcColors.primaryDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.primaryLight,
                  'FF7D9ECF',
                  TcColors.primaryDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.primaryMain,
                  'FF0F2B5C',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.primaryDark,
                  'FF0A1E42',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.primaryDarker,
                  'FF050F22',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Secondary (Orange)',
            note: 'Secondary palette handles auxiliary focus, accents, active states, and non-primary branding visual tags.',
            code: '''// Accessing Secondary Colors
Container(
  color: TcColors.secondaryMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.secondaryLighter,
                  'FFFFECE4',
                  TcColors.secondaryDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.secondaryLight,
                  'FFFFB399',
                  TcColors.secondaryDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.secondaryMain,
                  'FFF05A24',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.secondaryDark,
                  'FFC84517',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.secondaryDarker,
                  'FF802B0E',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Success (Green)',
            note: 'Success colors are utilized to reflect successful sync completion, approval prompts, and online status badges.',
            code: '''// Accessing Success Colors
Container(
  color: TcColors.successMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.successLighter,
                  'FFE1F8EB',
                  TcColors.successDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.successLight,
                  'FF86EFAC',
                  TcColors.successDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.successMain,
                  'FF22C55E',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.successDark,
                  'FF16A34A',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.successDarker,
                  'FF115E59',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Info (Blue)',
            note: 'Info colors are designed for non-critical helpful tips, notifications, user guides, or status updates.',
            code: '''// Accessing Info Colors
Container(
  color: TcColors.infoMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.infoLighter,
                  'FFCAFDF5',
                  TcColors.infoDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.infoLight,
                  'FF61F3F3',
                  TcColors.infoDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.infoMain,
                  'FF00B8D9',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.infoDark,
                  'FF006C9C',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.infoDarker,
                  'FF003768',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Warning (Orange/Yellow)',
            note: 'Warning colors highlight pending states, system warnings, or actions that require a bit of caution.',
            code: '''// Accessing Warning Colors
Container(
  color: TcColors.warningMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.warningLighter,
                  'FFFFF5CC',
                  TcColors.warningDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.warningLight,
                  'FFFFD666',
                  TcColors.warningDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.warningMain,
                  'FFFFAB00',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.warningDark,
                  'FFB77900',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.warningDarker,
                  'FF7A4F01',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Error (Red)',
            note: 'Error colors represent system errors, failed syncs, destructive operations (delete/reject), or validation issues.',
            code: '''// Accessing Error Colors
Container(
  color: TcColors.errorMain,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Lighter',
                  TcColors.errorLighter,
                  'FFFFE9D5',
                  TcColors.errorDarker,
                ),
                _ColorShadeItem(
                  'Light',
                  TcColors.errorLight,
                  'FFFFAC82',
                  TcColors.errorDarker,
                ),
                _ColorShadeItem(
                  'Main',
                  TcColors.errorMain,
                  'FFFF5630',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Dark',
                  TcColors.errorDark,
                  'FFB7211F',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Darker',
                  TcColors.errorDarker,
                  'FF7A0C2E',
                  TcColors.white,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Greys Scale',
            code: '''// Accessing Neutral Greys
Container(
  color: TcColors.grey500,
)''',
            overview: _buildColorGroup(
              shades: [
                _ColorShadeItem(
                  'Grey 50',
                  TcColors.grey50,
                  'FFFDFDFD',
                  TcColors.grey800,
                ),
                _ColorShadeItem(
                  'Grey 100',
                  TcColors.grey100,
                  'FFF9FAFB',
                  TcColors.grey800,
                ),
                _ColorShadeItem(
                  'Grey 200',
                  TcColors.grey200,
                  'FFF4F6F8',
                  TcColors.grey800,
                ),
                _ColorShadeItem(
                  'Grey 300',
                  TcColors.grey300,
                  'FFDFE3E8',
                  TcColors.grey800,
                ),
                _ColorShadeItem(
                  'Grey 400',
                  TcColors.grey400,
                  'FFC4CDD5',
                  TcColors.grey800,
                ),
                _ColorShadeItem(
                  'Grey 500',
                  TcColors.grey500,
                  'FF919EAB',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Grey 600',
                  TcColors.grey600,
                  'FF637381',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Grey 700',
                  TcColors.grey700,
                  'FF454F5B',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Grey 800',
                  TcColors.grey800,
                  'FF212B36',
                  TcColors.white,
                ),
                _ColorShadeItem(
                  'Grey 900',
                  TcColors.grey900,
                  'FF161C24',
                  TcColors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorGroup({
    required List<_ColorShadeItem> shades,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Column(
        children: shades.map((shade) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            color: shade.color,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  shade.name,
                  style: TcTypography.body2.copyWith(
                    color: shade.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '#${shade.hex}',
                  style: TcTypography.caption.copyWith(
                    color: shade.textColor,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ColorShadeItem {
  final String name;
  final Color color;
  final String hex;
  final Color textColor;

  const _ColorShadeItem(this.name, this.color, this.hex, this.textColor);
}
