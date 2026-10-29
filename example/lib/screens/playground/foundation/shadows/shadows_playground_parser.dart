import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

class ShadowsPlaygroundParser {
  static List<BoxShadow> parseShadow(String code, List<BoxShadow> defaultShadow) {
    if (code.contains('TcShadows.z1')) return TcShadows.z1;
    if (code.contains('TcShadows.z4')) return TcShadows.z4;
    if (code.contains('TcShadows.z8')) return TcShadows.z8;
    if (code.contains('TcShadows.z12')) return TcShadows.z12;
    if (code.contains('TcShadows.z16')) return TcShadows.z16;
    if (code.contains('TcShadows.z20')) return TcShadows.z20;
    if (code.contains('TcShadows.z24')) return TcShadows.z24;
    return defaultShadow;
  }

  static String parseShadowName(String code, String defaultName) {
    final match = RegExp(r'(TcShadows\.[a-zA-Z0-9]+)').firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultName;
    }
    return defaultName;
  }
}
