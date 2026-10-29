import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// Layout modes for [TcDateTimePicker].
enum TcDateTimePickerLayout {
  /// Displays an interactive tab header to switch between Date and Time view smoothly.
  /// Compact and ideal for mobile dialogs and cards.
  tabbed,

  /// Displays the Calendar on top and the Time Picker directly below.
  stacked,

  /// Displays the Calendar on the left and the Time Picker on the right.
  /// Ideal for wide modal dialogs, desktop, or tablet layouts.
  sideBySide,
}

/// A premium, highly customizable DateTime Picker component for the Tc Design System.
///
/// Combines date selection ([TcCalendar]) and time selection ([TcTimePicker])
/// into a single seamless widget returning a unified [DateTime].
class TcDateTimePicker extends StatefulWidget {
  /// The initial selected date and time.
  final DateTime initialDateTime;

  /// Callback triggered whenever the date or time changes.
  final ValueChanged<DateTime> onDateTimeChanged;

  /// The visual layout mode. Defaults to [TcDateTimePickerLayout.tabbed].
  final TcDateTimePickerLayout layout;

  /// The minimum selectable date.
  final DateTime? firstDate;

  /// The maximum selectable date.
  final DateTime? lastDate;

  /// Time format (12h with AM/PM or 24h). Defaults to [TcTimeFormat.h24].
  final TcTimeFormat timeFormat;

  /// Visual style of the time picker. Defaults to [TcTimePickerStyle.wheel].
  final TcTimePickerStyle timePickerStyle;

  /// Custom active color for highlighted elements. Defaults to primary brand color.
  final Color? activeColor;

  /// Label shown for the date selector tab/section. Defaults to 'Date'.
  final String dateLabel;

  /// Label shown for the time selector tab/section. Defaults to 'Time'.
  final String timeLabel;

  /// Whether selecting a date automatically switches the active tab to Time in [TcDateTimePickerLayout.tabbed] mode.
  /// Defaults to false.
  final bool autoSwitchToTimeOnDateSelect;

  /// Custom list of month names (12 items).
  final List<String>? monthNames;

  /// Custom list of weekday abbreviations (7 items).
  final List<String>? weekdays;

  /// Custom text style for header and date/time titles.
  final TextStyle? headerTextStyle;

  /// Custom text style for weekday names in the calendar.
  final TextStyle? weekdayTextStyle;

  /// Custom text style for days in the calendar.
  final TextStyle? dayTextStyle;

  /// Custom text style for the selected day.
  final TextStyle? selectedDayTextStyle;

  /// Custom text style for today's day.
  final TextStyle? todayTextStyle;

  /// Custom text style for time numbers.
  final TextStyle? timeTextStyle;

  /// Custom text style for AM/PM label.
  final TextStyle? ampmTextStyle;

  const TcDateTimePicker({
    super.key,
    required this.initialDateTime,
    required this.onDateTimeChanged,
    this.layout = TcDateTimePickerLayout.tabbed,
    this.firstDate,
    this.lastDate,
    this.timeFormat = TcTimeFormat.h24,
    this.timePickerStyle = TcTimePickerStyle.wheel,
    this.activeColor,
    this.dateLabel = 'Date',
    this.timeLabel = 'Time',
    this.autoSwitchToTimeOnDateSelect = false,
    this.monthNames,
    this.weekdays,
    this.headerTextStyle,
    this.weekdayTextStyle,
    this.dayTextStyle,
    this.selectedDayTextStyle,
    this.todayTextStyle,
    this.timeTextStyle,
    this.ampmTextStyle,
  });

  @override
  State<TcDateTimePicker> createState() => _TcDateTimePickerState();
}

class _TcDateTimePickerState extends State<TcDateTimePicker> {
  late DateTime _selectedDateTime;
  int _activeTabIndex = 0; // 0: Date, 1: Time

  static const List<String> _defaultShortMonths = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDateTime = widget.initialDateTime;
  }

  @override
  void didUpdateWidget(covariant TcDateTimePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialDateTime != widget.initialDateTime) {
      _selectedDateTime = widget.initialDateTime;
    }
  }

  void _updateDate(DateTime date) {
    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        _selectedDateTime.hour,
        _selectedDateTime.minute,
        _selectedDateTime.second,
      );
      if (widget.layout == TcDateTimePickerLayout.tabbed &&
          widget.autoSwitchToTimeOnDateSelect) {
        _activeTabIndex = 1;
      }
    });
    widget.onDateTimeChanged(_selectedDateTime);
  }

  void _updateTime(TimeOfDay time) {
    setState(() {
      _selectedDateTime = DateTime(
        _selectedDateTime.year,
        _selectedDateTime.month,
        _selectedDateTime.day,
        time.hour,
        time.minute,
      );
    });
    widget.onDateTimeChanged(_selectedDateTime);
  }

  String _formatDate(DateTime date) {
    final monthName = (widget.monthNames != null && widget.monthNames!.length >= 12)
        ? widget.monthNames![date.month - 1]
        : _defaultShortMonths[date.month - 1];
    return '${date.day} $monthName ${date.year}';
  }

  String _formatTime(DateTime dateTime) {
    if (widget.timeFormat == TcTimeFormat.h24) {
      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } else {
      final period = dateTime.hour >= 12 ? 'PM' : 'AM';
      int hour = dateTime.hour % 12;
      if (hour == 0) hour = 12;
      final minute = dateTime.minute.toString().padLeft(2, '0');
      return '$hour:$minute $period';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = widget.activeColor != null
        ? TcColors.resolve(context, widget.activeColor!)
        : Theme.of(context).colorScheme.primary;

    switch (widget.layout) {
      case TcDateTimePickerLayout.tabbed:
        return _buildTabbedLayout(themeColor);
      case TcDateTimePickerLayout.stacked:
        return _buildStackedLayout(themeColor);
      case TcDateTimePickerLayout.sideBySide:
        return _buildSideBySideLayout(themeColor);
    }
  }

  // ===========================================================================
  // LAYOUT 1: TABBED MODE
  // ===========================================================================

  Widget _buildTabbedLayout(Color themeColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTabSelector(themeColor),
        const SizedBox(height: 16),
        AnimatedCrossFade(
          firstChild: _buildCalendarSection(themeColor),
          secondChild: _buildTimePickerSection(themeColor),
          crossFadeState: _activeTabIndex == 0
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          duration: const Duration(milliseconds: 220),
          sizeCurve: Curves.easeInOut,
        ),
      ],
    );
  }

  Widget _buildTabSelector(Color themeColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final containerBg = isDark ? TcColors.grey800 : TcColors.grey100;

    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTabPill(
              title: widget.dateLabel,
              value: _formatDate(_selectedDateTime),
              icon: Icons.calendar_today_rounded,
              isActive: _activeTabIndex == 0,
              activeColor: themeColor,
              onTap: () => setState(() => _activeTabIndex = 0),
            ),
          ),
          const SizedBox(width: 4.0),
          Expanded(
            child: _buildTabPill(
              title: widget.timeLabel,
              value: _formatTime(_selectedDateTime),
              icon: Icons.access_time_rounded,
              isActive: _activeTabIndex == 1,
              activeColor: themeColor,
              onTap: () => setState(() => _activeTabIndex = 1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabPill({
    required String title,
    required String value,
    required IconData icon,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeBg = isDark ? TcColors.grey900 : Colors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isActive ? activeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
                    blurRadius: 4.0,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16.0,
              color: isActive ? activeColor : (isDark ? TcColors.grey400 : TcColors.grey500),
            ),
            const SizedBox(width: 6.0),
            Flexible(
              child: Text(
                value,
                style: TcTypography.subtitle2.copyWith(
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  color: isActive
                      ? (isDark ? Colors.white : TcColors.grey900)
                      : (isDark ? TcColors.grey400 : TcColors.grey500),
                  fontSize: 13.0,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // LAYOUT 2: STACKED (INLINE) MODE
  // ===========================================================================

  Widget _buildStackedLayout(Color themeColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark ? TcColors.grey700 : TcColors.grey200;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildCalendarSection(themeColor),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Divider(color: dividerColor, height: 1.0),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.timeLabel,
              style: TcTypography.subtitle2.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : TcColors.grey800,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
              decoration: BoxDecoration(
                color: themeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Text(
                _formatTime(_selectedDateTime),
                style: TcTypography.subtitle2.copyWith(
                  fontWeight: FontWeight.bold,
                  color: themeColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12.0),
        _buildTimePickerSection(themeColor),
      ],
    );
  }

  // ===========================================================================
  // LAYOUT 3: SIDE BY SIDE MODE
  // ===========================================================================

  Widget _buildSideBySideLayout(Color themeColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark ? TcColors.grey700 : TcColors.grey200;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: _buildCalendarSection(themeColor),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: VerticalDivider(color: dividerColor, width: 1.0),
          ),
          Expanded(
            flex: 4,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                  decoration: BoxDecoration(
                    color: themeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.access_time_rounded, size: 16.0, color: themeColor),
                      const SizedBox(width: 6.0),
                      Text(
                        _formatTime(_selectedDateTime),
                        style: TcTypography.subtitle2.copyWith(
                          fontWeight: FontWeight.bold,
                          color: themeColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),
                _buildTimePickerSection(themeColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // COMMON SECTIONS
  // ===========================================================================

  Widget _buildCalendarSection(Color themeColor) {
    return TcCalendar(
      selectedDate: _selectedDateTime,
      selectionMode: TcCalendarSelectionMode.single,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
      selectedColor: themeColor,
      headerTextStyle: widget.headerTextStyle,
      weekdayTextStyle: widget.weekdayTextStyle,
      dayTextStyle: widget.dayTextStyle,
      selectedDayTextStyle: widget.selectedDayTextStyle,
      todayTextStyle: widget.todayTextStyle,
      monthNames: widget.monthNames,
      weekdays: widget.weekdays,
      onDateSelected: _updateDate,
    );
  }

  Widget _buildTimePickerSection(Color themeColor) {
    return TcTimePicker(
      initialTime: TimeOfDay(
        hour: _selectedDateTime.hour,
        minute: _selectedDateTime.minute,
      ),
      format: widget.timeFormat,
      style: widget.timePickerStyle,
      activeColor: themeColor,
      timeTextStyle: widget.timeTextStyle,
      ampmTextStyle: widget.ampmTextStyle,
      onTimeChanged: _updateTime,
    );
  }
}
