import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

class TypographyPlaygroundParser {
  static TextStyle parseStyle(String code, TextStyle defaultStyle) {
    if (code.contains('TcTypography.h1')) return TcTypography.h1;
    if (code.contains('TcTypography.h2')) return TcTypography.h2;
    if (code.contains('TcTypography.h3')) return TcTypography.h3;
    if (code.contains('TcTypography.h4')) return TcTypography.h4;
    if (code.contains('TcTypography.h5')) return TcTypography.h5;
    if (code.contains('TcTypography.h6')) return TcTypography.h6;
    if (code.contains('TcTypography.subtitle1')) return TcTypography.subtitle1;
    if (code.contains('TcTypography.subtitle2')) return TcTypography.subtitle2;
    if (code.contains('TcTypography.body1')) return TcTypography.body1;
    if (code.contains('TcTypography.body2')) return TcTypography.body2;
    if (code.contains('TcTypography.caption')) return TcTypography.caption;
    return defaultStyle;
  }

  static String parseText(String code, String defaultText) {
    final match = RegExp("text:\\s*['\"](.*?)['\"]").firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultText;
    }
    return defaultText;
  }

  static String parseStyleName(String code, String defaultName) {
    final match = RegExp(r'(TcTypography\.[a-zA-Z0-9]+)').firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultName;
    }
    return defaultName;
  }
}
