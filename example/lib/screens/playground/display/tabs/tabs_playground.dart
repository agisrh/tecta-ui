import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../playground_shell.dart';
import 'tabs_playground_parser.dart';
import 'tabs_playground_docs.dart';

class TabsPlayground extends StatefulWidget {
  final ValueChanged<String> onTemplateChanged;

  const TabsPlayground({
    super.key,
    required this.onTemplateChanged,
  });

  @override
  State<TabsPlayground> createState() => _TabsPlaygroundState();
}

class _TabsPlaygroundState extends State<TabsPlayground> {
  TcTabsVariant _variant = TcTabsVariant.line;
  int _selectedIndex = 0;

  final String _defaultCode = '''import 'package:tecta_ui/tecta_ui.dart';
import 'package:flutter/material.dart';

Widget build(BuildContext context) {
  return TcTabs(
    variant: TcTabsVariant.line,
    selectedIndex: 0,
    tabs: [
      TcTab(label: 'Dashboard'),
      TcTab(label: 'Profile'),
      TcTab(label: 'Billing'),
    ],
    onTabChanged: (index) {},
  );
}''';

  void _onCodeChanged(String code) {
    setState(() {
      _variant = TabsPlaygroundParser.parseVariant(code, TcTabsVariant.line);
      _selectedIndex = TabsPlaygroundParser.parseSelectedIndex(code, 0).clamp(0, 2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundShell(
      templateName: 'Tabs',
      defaultCode: _defaultCode,
      onTemplateChanged: widget.onTemplateChanged,
      docContent: const TabsPlaygroundDocs(),
      onCodeChanged: _onCodeChanged,
      preview: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: TcTabs(
          variant: _variant,
          selectedIndex: _selectedIndex,
          tabs: const [
            TcTab(label: 'Dashboard'),
            TcTab(label: 'Profile'),
            TcTab(label: 'Billing'),
          ],
          onTabChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
