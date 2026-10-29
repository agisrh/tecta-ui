import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class TimelineShowcasePage extends StatelessWidget {
  const TimelineShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Timeline',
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
            title: 'Delivery Tracking (Solid Line, Outlined Indicator)',
            note: 'TcTimelineItem supports title, subtitle, time metadata, along with outlined circle node indicators.',
            code: '''TcTimeline(
  children: [
    TcTimelineItem(
      title: 'Order Placed',
      subtitle: 'Your order has been received.',
      time: '09:30 AM',
      indicatorType: TcTimelineIndicatorType.outlined,
      indicatorColor: TcColors.primaryMain,
    ),
  ],
)''',
            overview: const TcTimeline(
              children: [
                TcTimelineItem(
                  title: 'Order Placed',
                  subtitle: 'Your order has been received and confirmed',
                  time: '09:30 AM',
                  indicatorType: TcTimelineIndicatorType.outlined,
                  indicatorColor: TcColors.primaryMain,
                ),
                TcTimelineItem(
                  title: 'Processing',
                  subtitle: 'Item picked and packed at sorting facility',
                  time: '11:15 AM',
                  indicatorType: TcTimelineIndicatorType.outlined,
                  indicatorColor: TcColors.infoMain,
                ),
                TcTimelineItem(
                  title: 'Out for Delivery',
                  subtitle: 'Courier is delivering your package now',
                  time: '02:00 PM',
                  indicatorType: TcTimelineIndicatorType.outlined,
                  indicatorColor: TcColors.warningMain,
                ),
                TcTimelineItem(
                  title: 'Delivered',
                  subtitle: 'Successfully handed over to receptionist',
                  time: '03:45 PM',
                  indicatorType: TcTimelineIndicatorType.outlined,
                  indicatorColor: TcColors.successMain,
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Project Progress (Dashed Line, Soft Indicator)',
            note: 'Set lineType to TcTimelineLineType.dashed and indicatorType to TcTimelineIndicatorType.soft to render soft status backdrops.',
            code: '''TcTimelineItem(
  title: 'Planning',
  indicatorType: TcTimelineIndicatorType.soft,
  lineType: TcTimelineLineType.dashed,
)''',
            overview: const TcTimeline(
              children: [
                TcTimelineItem(
                  title: 'Requirement Analysis',
                  subtitle: 'Sprint planning and backlog grooming',
                  time: 'Mon',
                  indicatorType: TcTimelineIndicatorType.soft,
                  lineType: TcTimelineLineType.dashed,
                  indicatorColor: TcColors.primaryMain,
                ),
                TcTimelineItem(
                  title: 'UI Design Refinement',
                  subtitle: 'Figma mockups approved by steering committee',
                  time: 'Tue',
                  indicatorType: TcTimelineIndicatorType.soft,
                  lineType: TcTimelineLineType.dashed,
                  indicatorColor: TcColors.infoMain,
                ),
                TcTimelineItem(
                  title: 'Component Development',
                  subtitle: 'Coding custom widget components in Flutter',
                  time: 'Wed',
                  indicatorType: TcTimelineIndicatorType.soft,
                  lineType: TcTimelineLineType.dashed,
                  indicatorColor: TcColors.warningMain,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
