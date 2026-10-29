import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../playground_shell.dart';
import 'dialog_playground_parser.dart';
import 'dialog_playground_docs.dart';

class DialogPlayground extends StatefulWidget {
  final ValueChanged<String> onTemplateChanged;

  const DialogPlayground({
    super.key,
    required this.onTemplateChanged,
  });

  @override
  State<DialogPlayground> createState() => _DialogPlaygroundState();
}

class _DialogPlaygroundState extends State<DialogPlayground> {
  String _titleText = 'Confirm Delete';
  String _contentText = 'Are you sure you want to permanently delete this item?';

  final String _defaultCode = '''import 'package:tecta_ui/tecta_ui.dart';
import 'package:flutter/material.dart';

Widget build(BuildContext context) {
  return TcButton(
    label: 'Show Dialog',
    onPressed: () {
      showTcDialog(
        context,
        child: TcDialog(
          title: 'Confirm Delete',
          content: Text('Are you sure you want to permanently delete this item?'),
          actions: [
            TcButton(label: 'Cancel', onPressed: () {}),
            TcButton(label: 'Confirm', onPressed: () {}),
          ],
        ),
      );
    },
  );
}''';

  void _onCodeChanged(String code) {
    setState(() {
      _titleText = DialogPlaygroundParser.parseTitle(code, 'Confirm Delete');
      _contentText = DialogPlaygroundParser.parseContent(code, 'Are you sure you want to permanently delete this item?');
    });
  }

  void _showDialog() {
    showTcDialog(
      context,
      child: TcDialog(
        title: _titleText,
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(_contentText),
        ),
        actions: [
          TcButton(
            label: 'Cancel',
            color: TcColors.grey300,
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          TcButton(
            label: 'Confirm',
            color: TcColors.primaryMain,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundShell(
      templateName: 'Dialog',
      defaultCode: _defaultCode,
      onTemplateChanged: widget.onTemplateChanged,
      docContent: const DialogPlaygroundDocs(),
      onCodeChanged: _onCodeChanged,
      preview: Center(
        child: TcButton(
          label: 'Show Dialog',
          color: TcColors.primaryMain,
          onPressed: _showDialog,
        ),
      ),
    );
  }
}
