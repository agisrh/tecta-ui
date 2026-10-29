import 'package:tecta_ui/tecta_ui.dart';

class AlertPlaygroundParser {
  static TcAlertSeverity parseSeverity(String code, TcAlertSeverity defaultValue) {
    final match = RegExp(r'TcAlertSeverity\.([a-zA-Z]+)').firstMatch(code);
    if (match != null) {
      final val = match.group(1);
      return TcAlertSeverity.values.firstWhere(
        (e) => e.toString().split('.').last == val,
        orElse: () => defaultValue,
      );
    }
    return defaultValue;
  }

  static TcAlertVariant parseVariant(String code, TcAlertVariant defaultValue) {
    final match = RegExp(r'TcAlertVariant\.([a-zA-Z]+)').firstMatch(code);
    if (match != null) {
      final val = match.group(1);
      return TcAlertVariant.values.firstWhere(
        (e) => e.toString().split('.').last == val,
        orElse: () => defaultValue,
      );
    }
    return defaultValue;
  }

  static String parseTitle(String code, String defaultValue) {
    final match = RegExp(r"title:\s*[''](.*?)['']").firstMatch(code);
    if (match != null) {
      return match.group(1) ?? defaultValue;
    }
    return defaultValue;
  }

  static bool parseIsClosable(String code, bool defaultValue) {
    final match = RegExp(r'isClosable:\s*(true|false)').firstMatch(code);
    if (match != null) {
      return match.group(1) == 'true';
    }
    return defaultValue;
  }

  static String parseMessage(String code, String defaultValue) {
    final match = RegExp(r"message:\s*[''](.*?)['']").firstMatch(code);
    if (match != null) {
      return match.group(1) ?? defaultValue;
    }
    return defaultValue;
  }
}
