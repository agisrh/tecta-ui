import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class LabelShowcasePage extends StatelessWidget {
  const LabelShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Label',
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
            title: 'Visual Variants',
            note: 'TcLabel is a badge indicator available in four variants: Filled (high contrast), Outlined (clean borders), Soft (tinted opacity background), and Inverted.',
            code: '''// Filled
TcLabel(variant: TcLabelVariant.filled, label: 'Filled')

// Outlined
TcLabel(variant: TcLabelVariant.outlined, label: 'Outlined')

// Soft
TcLabel(variant: TcLabelVariant.soft, label: 'Soft')

// Inverted
TcLabel(variant: TcLabelVariant.inverted, label: 'Inverted')''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const TcLabel(text: 'Primary Filled', variant: TcLabelVariant.filled, color: TcColors.primaryMain),
                const TcLabel(text: 'Primary Outlined', variant: TcLabelVariant.outlined, color: TcColors.primaryMain),
                const TcLabel(text: 'Primary Soft', variant: TcLabelVariant.soft, color: TcColors.primaryMain),
                const TcLabel(text: 'Primary Inverted', variant: TcLabelVariant.inverted, color: TcColors.primaryMain),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'With Icons',
            note: 'Prepend startIcon or append endIcon to highlight warnings, statuses, or category indicators.',
            code: '''TcLabel(
  text: 'Success',
  startIcon: Icon(Icons.check),
)''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: const [
                TcLabel(
                  text: 'Approved',
                  variant: TcLabelVariant.filled,
                  color: TcColors.successMain,
                  startIcon: Icon(Icons.check_circle_rounded),
                ),
                TcLabel(
                  text: 'Alert Triggered',
                  variant: TcLabelVariant.outlined,
                  color: TcColors.errorMain,
                  startIcon: Icon(Icons.warning_amber_rounded),
                ),
                TcLabel(
                  text: 'Share Info',
                  variant: TcLabelVariant.soft,
                  color: TcColors.infoMain,
                  endIcon: Icon(Icons.share_outlined),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Semantic Palette Tones',
            note: 'Avail all design system semantic colors: Primary, Secondary, Success, Info, Warning, Error.',
            code: '''TcLabel(
  text: 'Warning',
  color: TcColors.warningMain,
)''',
            overview: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                const TcLabel(text: 'Info Status', variant: TcLabelVariant.soft, color: TcColors.infoMain),
                const TcLabel(text: 'Success Completed', variant: TcLabelVariant.soft, color: TcColors.successMain),
                const TcLabel(text: 'Warning Pending', variant: TcLabelVariant.soft, color: TcColors.warningMain),
                const TcLabel(text: 'Critical Error', variant: TcLabelVariant.soft, color: TcColors.errorMain),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
