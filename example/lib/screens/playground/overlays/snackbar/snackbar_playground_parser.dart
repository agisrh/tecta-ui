import 'package:tecta_ui/tecta_ui.dart';

class SnackbarPlaygroundParser {
  static String parseMessage(String code, String defaultMessage) {
    final match = RegExp("message:\\s*['\"](.*?)['\"]").firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultMessage;
    }
    return defaultMessage;
  }

  static TcSnackbarVariant parseVariant(String code, TcSnackbarVariant defaultVariant) {
    if (code.contains('TcSnackbarVariant.success')) return TcSnackbarVariant.success;
    if (code.contains('TcSnackbarVariant.warning')) return TcSnackbarVariant.warning;
    if (code.contains('TcSnackbarVariant.error')) return TcSnackbarVariant.error;
    if (code.contains('TcSnackbarVariant.info')) return TcSnackbarVariant.info;
    return defaultVariant;
  }
}
