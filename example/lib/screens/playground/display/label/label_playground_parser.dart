import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

class LabelPlaygroundParser {
  static String parseText(String code, String defaultText) {
    final match = RegExp("(text|label):\\s*['\"](.*?)['\"]").firstMatch(code);
    if (match != null && match.groupCount >= 2) {
      return match.group(2) ?? defaultText;
    }
    return defaultText;
  }

  static TcLabelVariant parseVariant(String code, TcLabelVariant defaultVariant) {
    if (code.contains('TcLabelVariant.filled')) return TcLabelVariant.filled;
    if (code.contains('TcLabelVariant.outlined')) return TcLabelVariant.outlined;
    if (code.contains('TcLabelVariant.inverted')) return TcLabelVariant.inverted;
    return TcLabelVariant.soft;
  }

  static Color parseColor(String code, Color defaultColor) {
    if (code.contains('TcColors.successMain')) return TcColors.successMain;
    if (code.contains('TcColors.warningMain')) return TcColors.warningMain;
    if (code.contains('TcColors.errorMain')) return TcColors.errorMain;
    if (code.contains('TcColors.infoMain')) return TcColors.infoMain;
    return defaultColor;
  }
}
