class PickerPlaygroundParser {
  static String parsePickerType(String code, String defaultType) {
    if (code.contains('showTcDatePicker')) return 'date';
    if (code.contains('showTcTimePicker')) return 'time';
    if (code.contains('showTcMonthPicker')) return 'month';
    if (code.contains('showTcYearPicker')) return 'year';
    return defaultType;
  }

  static String parseLabel(String code, String defaultLabel) {
    final match = RegExp("label:\\s*['\"](.*?)['\"]").firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultLabel;
    }
    return defaultLabel;
  }
}
