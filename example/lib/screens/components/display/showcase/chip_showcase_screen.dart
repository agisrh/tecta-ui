import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class ChipShowcasePage extends StatefulWidget {
  const ChipShowcasePage({super.key});

  @override
  State<ChipShowcasePage> createState() => _ChipShowcasePageState();
}

class _ChipShowcasePageState extends State<ChipShowcasePage> {
  void _showFeedback(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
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
                'Chip',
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
            note: 'TcChip is available in three visual variants: Filled (solid backdrop), Outlined (transparent with borders), and Soft (tinted opacity background).',
            code: '''// Filled
TcChip(variant: TcChipVariant.filled, label: 'Filled')

// Outlined
TcChip(variant: TcChipVariant.outlined, label: 'Outlined')

// Soft
TcChip(variant: TcChipVariant.soft, label: 'Soft')''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                TcChip(
                  label: 'Filled Chip',
                  variant: TcChipVariant.filled,
                  color: TcColors.primaryMain,
                  onTap: () => _showFeedback('Filled tapped'),
                ),
                TcChip(
                  label: 'Outlined Chip',
                  variant: TcChipVariant.outlined,
                  color: TcColors.primaryMain,
                  onTap: () => _showFeedback('Outlined tapped'),
                ),
                TcChip(
                  label: 'Soft Tinted Chip',
                  variant: TcChipVariant.soft,
                  color: TcColors.primaryMain,
                  onTap: () => _showFeedback('Soft tapped'),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'With Avatars & Custom Icons',
            note: 'Easily attach leading elements such as text avatars, custom image circles, action icons, or change delete button symbols.',
            code: '''TcChip(
  avatar: TcAvatar(text: 'M'),
  label: 'User Profile',
)

TcChip(
  icon: Icon(Icons.mood),
  label: 'Happy Status',
)''',
            overview: Wrap(
              spacing: 16,
              runSpacing: 12,
              children: [
                TcChip(
                  label: 'Marcus Carter',
                  variant: TcChipVariant.soft,
                  color: TcColors.successMain,
                  avatar: const TcAvatar(text: 'M'),
                  onTap: () => _showFeedback('User profile clicked'),
                ),
                TcChip(
                  label: 'Happy Mood',
                  variant: TcChipVariant.outlined,
                  color: TcColors.infoMain,
                  icon: const Icon(Icons.mood_rounded),
                  onTap: () => _showFeedback('Mood status clicked'),
                ),
                TcChip(
                  label: 'Custom Delete Icon',
                  variant: TcChipVariant.filled,
                  color: TcColors.primaryMain,
                  icon: const Icon(Icons.cloud_done_rounded),
                  onDelete: () => _showFeedback('Delete tapped'),
                  deleteIcon: const Icon(Icons.close_rounded, size: 14),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Sizes & Dimensions',
            note: 'TcChip supports small and medium sizing classes to fit into filter rows or compact metadata tags.',
            code: '''TcChip(
  size: TcChipSize.small,
  label: 'Small Density',
)''',
            overview: Row(
              children: [
                TcChip(
                  label: 'Small Density',
                  variant: TcChipVariant.soft,
                  size: TcChipSize.small,
                  color: TcColors.primaryMain,
                  avatar: const TcAvatar(text: 'S'),
                  onDelete: () => _showFeedback('Small deleted'),
                ),
                const SizedBox(width: 24),
                TcChip(
                  label: 'Medium Density',
                  variant: TcChipVariant.soft,
                  size: TcChipSize.medium,
                  color: TcColors.primaryMain,
                  avatar: const TcAvatar(text: 'M'),
                  onDelete: () => _showFeedback('Medium deleted'),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Disabled State',
            note: 'Deactivate chips by settings isEnabled to false to freeze click and delete actions.',
            code: '''TcChip(
  isEnabled: false,
  label: 'Disabled option',
)''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                TcChip(
                  label: 'Disabled Option',
                  variant: TcChipVariant.filled,
                  isEnabled: false,
                  avatar: const TcAvatar(text: 'D'),
                  onDelete: () {},
                ),
                TcChip(
                  label: 'Disabled Outlined',
                  variant: TcChipVariant.outlined,
                  isEnabled: false,
                  icon: const Icon(Icons.lock_rounded),
                  onDelete: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
