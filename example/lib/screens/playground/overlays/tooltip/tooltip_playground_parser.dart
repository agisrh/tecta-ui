import 'package:tecta_ui/tecta_ui.dart';

class TooltipPlaygroundParser {
  static String parseMessage(String code, String defaultMessage) {
    final match = RegExp("message:\\s*['\"](.*?)['\"]").firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return match.group(1) ?? defaultMessage;
    }
    return defaultMessage;
  }

  static TcTooltipPosition parsePosition(String code, TcTooltipPosition defaultPosition) {
    if (code.contains('TcTooltipPosition.bottom')) return TcTooltipPosition.bottom;
    if (code.contains('TcTooltipPosition.left')) return TcTooltipPosition.left;
    if (code.contains('TcTooltipPosition.right')) return TcTooltipPosition.right;
    return TcTooltipPosition.top;
  }
}
