import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../playground_shell.dart';
import 'label_playground_parser.dart';
import 'label_playground_docs.dart';

class LabelPlayground extends StatefulWidget {
  final ValueChanged<String> onTemplateChanged;

  const LabelPlayground({
    super.key,
    required this.onTemplateChanged,
  });

  @override
  State<LabelPlayground> createState() => _LabelPlaygroundState();
}

class _LabelPlaygroundState extends State<LabelPlayground> {
  String _labelText = 'Active Status';
  TcLabelVariant _variant = TcLabelVariant.soft;
  Color _color = TcColors.successMain;

  final String _defaultCode = '''import 'package:tecta_ui/tecta_ui.dart';
import 'package:flutter/material.dart';

Widget build(BuildContext context) {
  return TcLabel(
    text: 'Active Status',
    variant: TcLabelVariant.soft,
    color: TcColors.successMain,
  );
}''';

  void _onCodeChanged(String code) {
    setState(() {
      _labelText = LabelPlaygroundParser.parseText(code, 'Active Status');
      _variant = LabelPlaygroundParser.parseVariant(code, TcLabelVariant.soft);
      _color = LabelPlaygroundParser.parseColor(code, TcColors.successMain);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundShell(
      templateName: 'Label',
      defaultCode: _defaultCode,
      onTemplateChanged: widget.onTemplateChanged,
      docContent: const LabelPlaygroundDocs(),
      onCodeChanged: _onCodeChanged,
      preview: Center(
        child: TcLabel(
          text: _labelText,
          variant: _variant,
          color: _color,
        ),
      ),
    );
  }
}
