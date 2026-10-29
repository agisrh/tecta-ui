import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class DividerShowcasePage extends StatelessWidget {
  const DividerShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Divider',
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
            title: 'Horizontal Dividers',
            note: 'TcDivider supports horizontal separating lines with three styles: solid (default), dashed, and dotted.',
            code: '''// Solid
TcDivider()

// Dashed
TcDivider(style: TcDividerStyle.dashed)

// Dotted with custom color and thickness
TcDivider(
  style: TcDividerStyle.dotted,
  thickness: 3.0,
  color: Colors.blue,
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Solid Divider (Default)', style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : TcColors.grey700)),
                const SizedBox(height: 8),
                const TcDivider(),
                const SizedBox(height: 24),
                Text('Dashed Divider', style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : TcColors.grey700)),
                const SizedBox(height: 8),
                const TcDivider(style: TcDividerStyle.dashed),
                const SizedBox(height: 24),
                Text('Dotted Divider (Thick)', style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : TcColors.grey700)),
                const SizedBox(height: 8),
                const TcDivider(style: TcDividerStyle.dotted, thickness: 3.0),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Vertical Dividers',
            note: 'Switch orientation parameter to Axis.vertical to divide child rows inside Row/Flex layouts.',
            code: '''TcDivider(
  orientation: Axis.vertical,
  style: TcDividerStyle.dashed,
)''',
            overview: SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('Item A', style: TextStyle(color: isDark ? Colors.white70 : TcColors.grey700)),
                  const TcDivider(orientation: Axis.vertical),
                  Text('Item B', style: TextStyle(color: isDark ? Colors.white70 : TcColors.grey700)),
                  const TcDivider(
                    orientation: Axis.vertical,
                    style: TcDividerStyle.dashed,
                    color: TcColors.errorMain,
                  ),
                  Text('Item C', style: TextStyle(color: isDark ? Colors.white70 : TcColors.grey700)),
                ],
              ),
            ),
          ),
          ShowcaseSection(
            title: 'Dividers with Labels',
            note: 'Pass widget elements to label slot to embed text or icon markers, and set alignments to start, center (default), or end.',
            code: '''TcDivider(
  label: Text('OR'),
)

TcDivider(
  labelAlignment: TcDividerLabelAlignment.start,
  label: Text('Start Label'),
)''',
            overview: Column(
              children: [
                TcDivider(
                  label: Text(
                    'OR',
                    style: TcTypography.caption.copyWith(
                      color: isDark ? Colors.white38 : TcColors.grey500,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                TcDivider(
                  labelAlignment: TcDividerLabelAlignment.start,
                  label: Text(
                    'Section Header',
                    style: TcTypography.subtitle2.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white70 : TcColors.grey800,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                TcDivider(
                  labelAlignment: TcDividerLabelAlignment.end,
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 16,
                        color: TcColors.infoMain,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Details',
                        style: TcTypography.caption.copyWith(
                          color: TcColors.infoMain,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
