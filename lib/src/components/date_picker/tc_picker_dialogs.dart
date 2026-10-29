import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// Shows a dialog containing a [TcCalendar] to pick a single date.
Future<DateTime?> showTcDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
  Color? selectedColor,
  Color? todayColor,
  TextStyle? headerTextStyle,
  TextStyle? weekdayTextStyle,
  TextStyle? dayTextStyle,
  TextStyle? selectedDayTextStyle,
  TextStyle? todayTextStyle,
  Widget? confirmButton,
  Widget? cancelButton,
  String? title,
  List<String>? monthNames,
  List<String>? weekdays,
  TextStyle? weekendHeaderTextStyle,
  TextStyle? weekendDayTextStyle,
}) async {
  DateTime tempDate = initialDate;

  return showDialog<DateTime>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            backgroundColor: dialogBg,
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null) ...[
                      Text(
                        title,
                        style: TcTypography.subtitle1.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : TcColors.grey800,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    TcCalendar(
                      selectedDate: tempDate,
                      selectionMode: TcCalendarSelectionMode.single,
                      firstDate: firstDate,
                      lastDate: lastDate,
                      selectedColor: selectedColor,
                      todayColor: todayColor,
                      headerTextStyle: headerTextStyle,
                      weekdayTextStyle: weekdayTextStyle,
                      dayTextStyle: dayTextStyle,
                      selectedDayTextStyle: selectedDayTextStyle,
                      todayTextStyle: todayTextStyle,
                      monthNames: monthNames,
                      weekdays: weekdays,
                      weekendHeaderTextStyle: weekendHeaderTextStyle,
                      weekendDayTextStyle: weekendDayTextStyle,
                      onDateSelected: (date) {
                        setState(() {
                          tempDate = date;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        cancelButton ??
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                MaterialLocalizations.of(context).cancelButtonLabel,
                                style: TcTypography.subtitle2.copyWith(
                                  color: isDark ? TcColors.grey400 : TcColors.grey500,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        const SizedBox(width: 8),
                        confirmButton ??
                            TcButton(
                              label: MaterialLocalizations.of(context).okButtonLabel,
                              onPressed: () => Navigator.pop(context, tempDate),
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

/// Shows a dialog containing a [TcCalendar] to pick a date range.
Future<DateTimeRange?> showTcDateRangePicker({
  required BuildContext context,
  required DateTime? initialStartDate,
  required DateTime? initialEndDate,
  DateTime? firstDate,
  DateTime? lastDate,
  Color? selectedColor,
  Color? todayColor,
  Color? rangeColor,
  TextStyle? headerTextStyle,
  TextStyle? weekdayTextStyle,
  TextStyle? dayTextStyle,
  TextStyle? selectedDayTextStyle,
  TextStyle? todayTextStyle,
  Widget? confirmButton,
  Widget? cancelButton,
  String? title,
  List<String>? monthNames,
  List<String>? weekdays,
  TextStyle? weekendHeaderTextStyle,
  TextStyle? weekendDayTextStyle,
}) async {
  DateTime? tempStart = initialStartDate;
  DateTime? tempEnd = initialEndDate;

  return showDialog<DateTimeRange>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            backgroundColor: dialogBg,
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null) ...[
                      Text(
                        title,
                        style: TcTypography.subtitle1.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : TcColors.grey800,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    TcCalendar(
                      rangeStartDate: tempStart,
                      rangeEndDate: tempEnd,
                      selectionMode: TcCalendarSelectionMode.range,
                      firstDate: firstDate,
                      lastDate: lastDate,
                      selectedColor: selectedColor,
                      todayColor: todayColor,
                      rangeColor: rangeColor,
                      headerTextStyle: headerTextStyle,
                      weekdayTextStyle: weekdayTextStyle,
                      dayTextStyle: dayTextStyle,
                      selectedDayTextStyle: selectedDayTextStyle,
                      todayTextStyle: todayTextStyle,
                      monthNames: monthNames,
                      weekdays: weekdays,
                      weekendHeaderTextStyle: weekendHeaderTextStyle,
                      weekendDayTextStyle: weekendDayTextStyle,
                      onRangeSelected: (start, end) {
                        setState(() {
                          tempStart = start;
                          tempEnd = end;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        cancelButton ??
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                MaterialLocalizations.of(context).cancelButtonLabel,
                                style: TcTypography.subtitle2.copyWith(
                                  color: isDark ? TcColors.grey400 : TcColors.grey500,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        const SizedBox(width: 8),
                        confirmButton ??
                            TcButton(
                              label: MaterialLocalizations.of(context).okButtonLabel,
                              onPressed: () {
                                if (tempStart != null && tempEnd != null) {
                                  Navigator.pop(
                                      context, DateTimeRange(start: tempStart!, end: tempEnd!));
                                } else {
                                  Navigator.pop(context);
                                }
                              },
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

/// Shows a dialog containing a [TcMonthPicker] to pick a month.
Future<int?> showTcMonthPicker({
  required BuildContext context,
  required int initialMonth,
  Color? selectedColor,
  TextStyle? gridTextStyle,
  TextStyle? selectedGridTextStyle,
  Widget? confirmButton,
  Widget? cancelButton,
  List<String>? monthNames,
  String? title,
}) async {
  int tempMonth = initialMonth;

  return showDialog<int>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            backgroundColor: dialogBg,
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title ?? 'Select Month',
                      style: TcTypography.subtitle1.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : TcColors.grey800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TcMonthPicker(
                      selectedMonth: tempMonth,
                      selectedColor: selectedColor,
                      gridTextStyle: gridTextStyle,
                      selectedGridTextStyle: selectedGridTextStyle,
                      monthNames: monthNames,
                      onMonthSelected: (month) {
                        setState(() {
                          tempMonth = month;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        cancelButton ??
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                MaterialLocalizations.of(context).cancelButtonLabel,
                                style: TcTypography.subtitle2.copyWith(
                                  color: isDark ? TcColors.grey400 : TcColors.grey500,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        const SizedBox(width: 8),
                        confirmButton ??
                            TcButton(
                              label: MaterialLocalizations.of(context).okButtonLabel,
                              onPressed: () => Navigator.pop(context, tempMonth),
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

/// Shows a dialog containing a [TcYearPicker] to pick a year.
Future<int?> showTcYearPicker({
  required BuildContext context,
  required int initialYear,
  int? firstYear,
  int? lastYear,
  Color? selectedColor,
  TextStyle? gridTextStyle,
  TextStyle? selectedGridTextStyle,
  Widget? confirmButton,
  Widget? cancelButton,
  String? title,
}) async {
  int tempYear = initialYear;

  return showDialog<int>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
            backgroundColor: dialogBg,
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title ?? 'Select Year',
                      style: TcTypography.subtitle1.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : TcColors.grey800,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TcYearPicker(
                      selectedYear: tempYear,
                      firstYear: firstYear,
                      lastYear: lastYear,
                      selectedColor: selectedColor,
                      gridTextStyle: gridTextStyle,
                      selectedGridTextStyle: selectedGridTextStyle,
                      onYearSelected: (year) {
                        setState(() {
                          tempYear = year;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        cancelButton ??
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                MaterialLocalizations.of(context).cancelButtonLabel,
                                style: TcTypography.subtitle2.copyWith(
                                  color: isDark ? TcColors.grey400 : TcColors.grey500,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        const SizedBox(width: 8),
                        confirmButton ??
                            TcButton(
                              label: MaterialLocalizations.of(context).okButtonLabel,
                              onPressed: () => Navigator.pop(context, tempYear),
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

/// Shows a dialog containing a [TcTimePicker] to pick a time of day.
Future<TimeOfDay?> showTcTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  TcTimeFormat format = TcTimeFormat.h24,
  TcTimePickerStyle style = TcTimePickerStyle.wheel,
  Color? activeColor,
  TextStyle? timeTextStyle,
  TextStyle? ampmTextStyle,
  Widget? confirmButton,
  Widget? cancelButton,
  String? title,
}) async {
  TimeOfDay tempTime = initialTime;

  return showDialog<TimeOfDay>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        backgroundColor: dialogBg,
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title ?? 'Select Time',
                  style: TcTypography.subtitle1.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : TcColors.grey800,
                  ),
                ),
                const SizedBox(height: 16),
                TcTimePicker(
                  initialTime: tempTime,
                  format: format,
                  style: style,
                  activeColor: activeColor,
                  timeTextStyle: timeTextStyle,
                  ampmTextStyle: ampmTextStyle,
                  onTimeChanged: (time) {
                    tempTime = time;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    cancelButton ??
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            MaterialLocalizations.of(context).cancelButtonLabel,
                            style: TcTypography.subtitle2.copyWith(
                              color: isDark ? TcColors.grey400 : TcColors.grey500,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    const SizedBox(width: 8),
                    confirmButton ??
                        TcButton(
                          label: MaterialLocalizations.of(context).okButtonLabel,
                          onPressed: () => Navigator.pop(context, tempTime),
                        ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Shows a dialog containing a [TcDateTimePicker] to pick both date and time.
Future<DateTime?> showTcDateTimePicker({
  required BuildContext context,
  required DateTime initialDateTime,
  DateTime? firstDate,
  DateTime? lastDate,
  TcTimeFormat timeFormat = TcTimeFormat.h24,
  TcTimePickerStyle timePickerStyle = TcTimePickerStyle.wheel,
  TcDateTimePickerLayout layout = TcDateTimePickerLayout.tabbed,
  Color? activeColor,
  Widget? confirmButton,
  Widget? cancelButton,
  String? title,
  String dateLabel = 'Date',
  String timeLabel = 'Time',
  bool autoSwitchToTimeOnDateSelect = false,
  List<String>? monthNames,
  List<String>? weekdays,
  TextStyle? headerTextStyle,
  TextStyle? weekdayTextStyle,
  TextStyle? dayTextStyle,
  TextStyle? selectedDayTextStyle,
  TextStyle? todayTextStyle,
  TextStyle? timeTextStyle,
  TextStyle? ampmTextStyle,
}) async {
  DateTime tempDateTime = initialDateTime;
  final double maxWidth = layout == TcDateTimePickerLayout.sideBySide ? 640.0 : 360.0;

  return showDialog<DateTime>(
    context: context,
    builder: (BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      final dialogBg = isDark ? TcColors.grey800 : Colors.white;

      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        backgroundColor: dialogBg,
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  Text(
                    title,
                    style: TcTypography.subtitle1.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : TcColors.grey800,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                TcDateTimePicker(
                  initialDateTime: tempDateTime,
                  layout: layout,
                  firstDate: firstDate,
                  lastDate: lastDate,
                  timeFormat: timeFormat,
                  timePickerStyle: timePickerStyle,
                  activeColor: activeColor,
                  dateLabel: dateLabel,
                  timeLabel: timeLabel,
                  autoSwitchToTimeOnDateSelect: autoSwitchToTimeOnDateSelect,
                  monthNames: monthNames,
                  weekdays: weekdays,
                  headerTextStyle: headerTextStyle,
                  weekdayTextStyle: weekdayTextStyle,
                  dayTextStyle: dayTextStyle,
                  selectedDayTextStyle: selectedDayTextStyle,
                  todayTextStyle: todayTextStyle,
                  timeTextStyle: timeTextStyle,
                  ampmTextStyle: ampmTextStyle,
                  onDateTimeChanged: (dateTime) {
                    tempDateTime = dateTime;
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    cancelButton ??
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            MaterialLocalizations.of(context).cancelButtonLabel,
                            style: TcTypography.subtitle2.copyWith(
                              color: isDark ? TcColors.grey400 : TcColors.grey500,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    const SizedBox(width: 8),
                    confirmButton ??
                        TcButton(
                          label: MaterialLocalizations.of(context).okButtonLabel,
                          onPressed: () => Navigator.pop(context, tempDateTime),
                        ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
