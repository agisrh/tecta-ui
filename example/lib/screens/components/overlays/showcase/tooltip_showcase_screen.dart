import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class TooltipShowcasePage extends StatelessWidget {
  const TooltipShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Tooltip',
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
            title: 'Tooltip Positions & Triggers',
            note: 'TcTooltip wraps target child elements to display helper texts on hover/long-press. Supports top, bottom, left, right directions.',
            code: '''TcTooltip(
  message: 'Top validation hint',
  position: TcTooltipPosition.top,
  child: Icon(Icons.vpn_key),
)''',
            overview: SizedBox(
              width: 500,
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Tooltip Top'),
                    subtitle: const Text('Hover/long-press key icon'),
                    trailing: TcTooltip(
                      message: 'Secure account key validation hint',
                      position: TcTooltipPosition.top,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: TcColors.primaryMain.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.vpn_key_outlined, color: TcColors.primaryMain),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Tooltip Bottom'),
                    subtitle: const Text('Hover/long-press settings icon'),
                    trailing: TcTooltip(
                      message: 'System configure preferences panel',
                      position: TcTooltipPosition.bottom,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: TcColors.successMain.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.settings_outlined, color: TcColors.successMain),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Tooltip Left'),
                    subtitle: const Text('Hover/long-press info icon'),
                    trailing: TcTooltip(
                      message: 'Left positioned details note',
                      position: TcTooltipPosition.left,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: TcColors.infoMain.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.info_outline, color: TcColors.infoMain),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ShowcaseSection(
            title: 'Tap Toggle & Visibility Durations',
            note: 'Set triggerOnTap to true to display the tooltip on single click, and custom displayDuration to set auto-hide delays.',
            code: '''TcTooltip(
  message: 'Click trigger active',
  triggerOnTap: true,
  displayDuration: Duration(seconds: 4),
  child: Icon(Icons.touch_app),
)''',
            overview: SizedBox(
              width: 500,
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Tap to Toggle Tooltip'),
                    subtitle: const Text('Tap icon to toggle tooltip, tap outside to close'),
                    trailing: TcTooltip(
                      message: 'Single tap trigger mode activated!',
                      triggerOnTap: true,
                      position: TcTooltipPosition.top,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: TcColors.warningMain.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.touch_app_outlined, color: TcColors.warningMain),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Tap Trigger with Custom Duration'),
                    subtitle: const Text('Auto hides after 5 seconds'),
                    trailing: TcTooltip(
                      message: 'Stays visible for 5s or until tapped outside',
                      trigger: TcTooltipTrigger.tap,
                      displayDuration: const Duration(seconds: 5),
                      position: TcTooltipPosition.bottom,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: TcColors.secondaryMain.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.timer_outlined, color: TcColors.secondaryMain),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
