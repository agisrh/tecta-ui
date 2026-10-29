import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

class ColorsPlaygroundParser {
  static double parseWidth(String code, double defaultValue) {
    final match = RegExp(r'width:\s*(\d+)').firstMatch(code);
    if (match != null) {
      return double.tryParse(match.group(1) ?? '') ?? defaultValue;
    }
    return defaultValue;
  }

  static double parseHeight(String code, double defaultValue) {
    final match = RegExp(r'height:\s*(\d+)').firstMatch(code);
    if (match != null) {
      return double.tryParse(match.group(1) ?? '') ?? defaultValue;
    }
    return defaultValue;
  }

  static double parseRadius(String code, double defaultValue) {
    final match = RegExp(r'BorderRadius\.circular\((\d+)\)').firstMatch(code);
    if (match != null) {
      return double.tryParse(match.group(1) ?? '') ?? defaultValue;
    }
    return defaultValue;
  }

  static String parseColorName(String code, String defaultValue) {
    final match = RegExp(r'TcColors\.([a-zA-Z0-9]+)').firstMatch(code);
    if (match != null) {
      return match.group(1) ?? defaultValue;
    }
    return defaultValue;
  }

  static Color getColorFromName(String name) {
    switch (name) {
      case 'primaryLighter': return TcColors.primaryLighter;
      case 'primaryLight': return TcColors.primaryLight;
      case 'primaryMain': return TcColors.primaryMain;
      case 'primaryDark': return TcColors.primaryDark;
      case 'primaryDarker': return TcColors.primaryDarker;
      case 'secondaryLighter': return TcColors.secondaryLighter;
      case 'secondaryLight': return TcColors.secondaryLight;
      case 'secondaryMain': return TcColors.secondaryMain;
      case 'secondaryDark': return TcColors.secondaryDark;
      case 'secondaryDarker': return TcColors.secondaryDarker;
      case 'infoLighter': return TcColors.infoLighter;
      case 'infoLight': return TcColors.infoLight;
      case 'infoMain': return TcColors.infoMain;
      case 'infoDark': return TcColors.infoDark;
      case 'infoDarker': return TcColors.infoDarker;
      case 'successLighter': return TcColors.successLighter;
      case 'successLight': return TcColors.successLight;
      case 'successMain': return TcColors.successMain;
      case 'successDark': return TcColors.successDark;
      case 'successDarker': return TcColors.successDarker;
      case 'warningLighter': return TcColors.warningLighter;
      case 'warningLight': return TcColors.warningLight;
      case 'warningMain': return TcColors.warningMain;
      case 'warningDark': return TcColors.warningDark;
      case 'warningDarker': return TcColors.warningDarker;
      case 'errorLighter': return TcColors.errorLighter;
      case 'errorLight': return TcColors.errorLight;
      case 'errorMain': return TcColors.errorMain;
      case 'errorDark': return TcColors.errorDark;
      case 'errorDarker': return TcColors.errorDarker;
      default: return TcColors.primaryMain;
    }
  }
}
