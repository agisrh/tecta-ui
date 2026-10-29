import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../playground_shell.dart';
import 'button_playground_parser.dart';
import 'button_playground_docs.dart';

class ButtonPlayground extends StatefulWidget {
  final ValueChanged<String> onTemplateChanged;

  const ButtonPlayground({
    super.key,
    required this.onTemplateChanged,
  });

  @override
  State<ButtonPlayground> createState() => _ButtonPlaygroundState();
}

class _ButtonPlaygroundState extends State<ButtonPlayground> {
  String _btnLabel = 'Get started';
  TcButtonVariant _btnVariant = TcButtonVariant.contained;
  TcButtonSize _btnSize = TcButtonSize.medium;
  bool _btnLoading = false;
  bool _btnHasIcon = false;

  final String _defaultCode = '''import 'package:tecta_ui/tecta_ui.dart';

Widget build(BuildContext context) {
  return TcButton(
    label: 'Get started',
    variant: TcButtonVariant.contained,
    size: TcButtonSize.medium,
    loading: false,
    hasIcon: false,
  );
}''';

  void _onCodeChanged(String code) {
    setState(() {
      _btnVariant = ButtonPlaygroundParser.parseVariant(code, TcButtonVariant.contained);
      _btnSize = ButtonPlaygroundParser.parseSize(code, TcButtonSize.medium);
      _btnLoading = ButtonPlaygroundParser.parseLoading(code, false);
      _btnHasIcon = ButtonPlaygroundParser.parseHasIcon(code, false);
      _btnLabel = ButtonPlaygroundParser.parseLabel(code, 'Get started');
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlaygroundShell(
      templateName: 'Button',
      defaultCode: _defaultCode,
      onTemplateChanged: widget.onTemplateChanged,
      docContent: const ButtonPlaygroundDocs(),
      onCodeChanged: _onCodeChanged,
      preview: TcButton(
        label: _btnLabel,
        variant: _btnVariant,
        size: _btnSize,
        loading: _btnLoading,
        color: TcColors.primaryMain,
        icon: _btnHasIcon ? const Icon(SolarLinearIcons.letter) : null,
        onPressed: () {},
      ),
    );
  }
}
