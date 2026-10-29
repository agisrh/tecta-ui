import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../playground_shell.dart';
import 'dropdown_menu_playground_parser.dart';
import 'dropdown_menu_playground_docs.dart';

class DropdownMenuPlayground extends StatefulWidget {
  final ValueChanged<String> onTemplateChanged;

  const DropdownMenuPlayground({
    super.key,
    required this.onTemplateChanged,
  });

  @override
  State<DropdownMenuPlayground> createState() => _DropdownMenuPlaygroundState();
}

class _DropdownMenuPlaygroundState extends State<DropdownMenuPlayground> {
  String _triggerLabelText = 'Click Options';

  final String _defaultCode = '''import 'package:tecta_ui/tecta_ui.dart';
import 'package:flutter/material.dart';

Widget build(BuildContext context) {
  return TcDropdownMenu(
    onItemSelected: (index) {},
    items: [
      TcDropdownItem(label: 'Edit Profile'),
      TcDropdownItem(label: 'Account Settings'),
      TcDropdownItem.divider(),
      TcDropdownItem(label: 'Logout'),
    ],
    child: TcButton(
      label: 'Click Options',
      onPressed: () {},
    ),
  );
}''';

  void _onCodeChanged(String code) {
    setState(() {
      _triggerLabelText = DropdownMenuPlaygroundParser.parseTriggerLabel(code, 'Click Options');
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundShell(
      templateName: 'DropdownMenu',
      defaultCode: _defaultCode,
      onTemplateChanged: widget.onTemplateChanged,
      docContent: const DropdownMenuPlaygroundDocs(),
      onCodeChanged: _onCodeChanged,
      preview: Center(
        child: TcDropdownMenu(
          onItemSelected: (index) {},
          items: const [
            TcDropdownItem(
              label: 'Edit Profile',
              icon: Icons.person_outline_rounded,
            ),
            TcDropdownItem(
              label: 'Account Settings',
              icon: Icons.settings_outlined,
            ),
            TcDropdownItem(isDivider: true),
            TcDropdownItem(
              label: 'Logout',
              icon: Icons.logout_rounded,
              isDestructive: true,
            ),
          ],
          child: TcButton(
            label: _triggerLabelText,
            color: TcColors.primaryMain,
            onPressed: () {},
          ),
        ),
      ),
    );
  }
}
