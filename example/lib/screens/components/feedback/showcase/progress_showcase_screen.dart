import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class ProgressShowcasePage extends StatelessWidget {
  const ProgressShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final googleColors = [
      TcColors.infoMain,
      TcColors.errorMain,
      TcColors.warningMain,
      TcColors.successMain,
    ];

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Progress',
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
            title: 'Google Multi-Color Spinners',
            note: 'Pass a list of colors to cycle track colors smoothly during continuous animation rotations.',
            code: '''TcCircularProgress(
  size: 40,
  strokeWidth: 4,
  colors: [Colors.blue, Colors.red, Colors.yellow, Colors.green],
)''',
            overview: Row(
              children: [
                TcCircularProgress(size: 40, strokeWidth: 4, colors: googleColors),
                const SizedBox(width: 32),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cycling linear progress bar track:',
                        style: TextStyle(fontSize: 12, color: isDark ? Colors.white54 : TcColors.grey500),
                      ),
                      const SizedBox(height: 8),
                      TcLinearProgress(height: 6, colors: googleColors),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Circular Indicators',
            note: 'Support custom sizes, stroke thickness, solid colors, and determinate values.',
            code: '''// Indeterminate
TcCircularProgress(size: 40, color: Colors.blue)

// Determinate (75%)
TcCircularProgress(value: 0.75, size: 40)''',
            overview: Wrap(
              spacing: 24,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const TcCircularProgress(size: 24, strokeWidth: 3),
                const TcCircularProgress(
                  size: 40,
                  strokeWidth: 4,
                  color: TcColors.infoMain,
                ),
                const TcCircularProgress(
                  size: 56,
                  strokeWidth: 5,
                  color: TcColors.successMain,
                ),
                TcCircularProgress(
                  value: 0.75,
                  size: 44,
                  strokeWidth: 4.5,
                  color: TcColors.warningMain,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Linear Indicators',
            note: 'Linear tracks with standard or custom heights and optional determinate values to track process completion.',
            code: '''// Indeterminate linear
TcLinearProgress(height: 4)

// Determinate linear (40%)
TcLinearProgress(value: 0.40, color: Colors.green)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TcLinearProgress(),
                const SizedBox(height: 16),
                const TcLinearProgress(color: TcColors.infoMain, height: 4),
                const SizedBox(height: 24),
                Text(
                  'Upload progress: 85%',
                  style: TextStyle(fontSize: 12, color: isDark ? Colors.white54 : TcColors.grey500),
                ),
                const SizedBox(height: 8),
                const TcLinearProgress(value: 0.85, color: TcColors.successMain, height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
