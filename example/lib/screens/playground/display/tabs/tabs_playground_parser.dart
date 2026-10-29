import 'package:tecta_ui/tecta_ui.dart';

class TabsPlaygroundParser {
  static TcTabsVariant parseVariant(String code, TcTabsVariant defaultVariant) {
    if (code.contains('TcTabsVariant.pill')) return TcTabsVariant.pill;
    if (code.contains('TcTabsVariant.contained')) return TcTabsVariant.contained;
    return TcTabsVariant.line;
  }

  static int parseSelectedIndex(String code, int defaultIndex) {
    final match = RegExp(r'selectedIndex:\s*(\d+)').firstMatch(code);
    if (match != null && match.groupCount >= 1) {
      return int.tryParse(match.group(1) ?? '') ?? defaultIndex;
    }
    return defaultIndex;
  }
}
