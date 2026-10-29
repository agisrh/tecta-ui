import 'package:tecta_ui/tecta_ui.dart';

class ButtonPlaygroundParser {
  static TcButtonVariant parseVariant(String code, TcButtonVariant defaultValue) {
    final match = RegExp(r'TcButtonVariant\.([a-zA-Z]+)').firstMatch(code);
    if (match != null) {
      final val = match.group(1);
      return TcButtonVariant.values.firstWhere(
        (e) => e.toString().split('.').last == val,
        orElse: () => defaultValue,
      );
    }
    return defaultValue;
  }

  static TcButtonSize parseSize(String code, TcButtonSize defaultValue) {
    final match = RegExp(r'TcButtonSize\.([a-zA-Z]+)').firstMatch(code);
    if (match != null) {
      final val = match.group(1);
      return TcButtonSize.values.firstWhere(
        (e) => e.toString().split('.').last == val,
        orElse: () => defaultValue,
      );
    }
    return defaultValue;
  }

  static bool parseLoading(String code, bool defaultValue) {
    final match = RegExp(r'loading:\s*(true|false)').firstMatch(code);
    if (match != null) {
      return match.group(1) == 'true';
    }
    return defaultValue;
  }

  static bool parseHasIcon(String code, bool defaultValue) {
    final match = RegExp(r'hasIcon:\s*(true|false)').firstMatch(code);
    if (match != null) {
      return match.group(1) == 'true';
    }
    return defaultValue;
  }

  static String parseLabel(String code, String defaultValue) {
    final match = RegExp(r"label:\s*[''](.*?)['']").firstMatch(code);
    if (match != null) {
      return match.group(1) ?? defaultValue;
    }
    return defaultValue;
  }
}
