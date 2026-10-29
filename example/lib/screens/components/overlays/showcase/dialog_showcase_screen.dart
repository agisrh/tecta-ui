import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class DialogShowcasePage extends StatelessWidget {
  const DialogShowcasePage({super.key});

  void _showAlertConfirmation(BuildContext context, bool isDark) {
    showTcDialog(
      context,
      child: TcDialog(
        title: "Use Google's location service?",
        content: Text(
          'Let Google help apps determine location. This means sending anonymous location data to Google, even when no apps are running.',
          style: TcTypography.body2.copyWith(color: isDark ? Colors.white60 : TcColors.grey600),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Disagree',
              style: TextStyle(color: TcColors.errorMain, fontWeight: FontWeight.bold),
            ),
          ),
          TcButton(
            label: 'Agree',
            color: TcColors.primaryMain,
            size: TcButtonSize.small,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _showFormDialog(BuildContext context, bool isDark) {
    showTcDialog(
      context,
      child: TcDialog(
        title: 'Subscribe',
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'To subscribe to this website, please enter your email address here. We will send updates occasionally.',
              style: TcTypography.body2.copyWith(color: isDark ? Colors.white60 : TcColors.grey600),
            ),
            const SizedBox(height: 16.0),
            const TcTextField(
              label: 'Email Address',
              suffixIcon: Icon(Icons.mail),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TcButton(
            label: 'Subscribe',
            color: TcColors.primaryMain,
            size: TcButtonSize.small,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _showScrollableDialog(BuildContext context, bool isDark) {
    showTcDialog(
      context,
      child: TcDialog(
        title: 'Terms of Service',
        scrollable: true,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(15, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Text(
                '${index + 1}. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aliquam ac convallis lacus. Curabitur vel erat vel eros sollicitudin condimentum eu ac risus. Integer vestibulum, nisl sed pretium pretium, mauris lectus hendrerit metus, quis vestibulum metus dolor vitae lorem.',
                style: TcTypography.body2.copyWith(color: isDark ? Colors.white60 : TcColors.grey600),
              ),
            );
          }),
        ),
        actions: [
          TcButton(
            label: 'Close',
            color: TcColors.grey800,
            size: TcButtonSize.small,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _showFullscreenDialog(BuildContext context) {
    bool vibrate = true;

    showTcDialog(
      context,
      child: StatefulBuilder(
        builder: (context, setState) {
          return TcDialog(
            isFullscreen: true,
            title: 'Settings',
            onClose: () => Navigator.pop(context),
            content: ListView(
              children: [
                ListTile(
                  title: const Text('Phone Ringtone'),
                  subtitle: const Text('Flutey phone'),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Default notification sound'),
                  subtitle: const Text('Pixie dust'),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Vibrate for calls'),
                  trailing: TcSwitch(
                    value: vibrate,
                    onChanged: (val) {
                      setState(() {
                        vibrate = val;
                      });
                    },
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('SAVE', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Dialog',
                style: TcTypography.h4.copyWith(
                  color: isDark ? Colors.white : TcColors.grey800,
                ),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  color: theme.dividerColor,
                  height: 1.0,
                ),
              ),
            ),
      body: ShowcasePageLayout(
        sections: [
          ShowcaseSection(
            title: 'Alert Dialog',
            note: 'Standard alert confirmation layout wrapping title, description, and action button rows.',
            code: '''showTcDialog(
  context,
  child: TcDialog(
    title: 'Confirm deletion?',
    content: Text('This action cannot be undone.'),
    actions: [
      TextButton(onPressed: () => {}, child: Text('Cancel')),
      TcButton(label: 'Delete', onPressed: () => {}),
    ],
  ),
)''',
            overview: TcButton(
              label: 'Trigger Alert Dialog',
              onPressed: () => _showAlertConfirmation(context, isDark),
            ),
          ),
          ShowcaseSection(
            title: 'Form Input Dialog',
            note: 'Pass forms, text fields, or options inside the content slot of TcDialog.',
            code: '''TcDialog(
  title: 'Input Form',
  content: Column(
    children: [TcTextField(...)],
  ),
)''',
            overview: TcButton(
              label: 'Trigger Form Dialog',
              color: TcColors.successMain,
              onPressed: () => _showFormDialog(context, isDark),
            ),
          ),
          ShowcaseSection(
            title: 'Scrollable Long Content',
            note: 'Set scrollable parameter to true to automatically wrap dialog contents inside a scrolling viewport.',
            code: '''TcDialog(
  scrollable: true,
  content: Column(...),
)''',
            overview: TcButton(
              label: 'Trigger Scrollable Dialog',
              color: TcColors.warningMain,
              onPressed: () => _showScrollableDialog(context, isDark),
            ),
          ),
          ShowcaseSection(
            title: 'Fullscreen Viewport',
            note: 'Set isFullscreen to true to stretch the dialog to occupy the full screen width and height.',
            code: '''TcDialog(
  isFullscreen: true,
  content: ListView(...),
)''',
            overview: TcButton(
              label: 'Trigger Fullscreen Dialog',
              color: Colors.purple,
              onPressed: () => _showFullscreenDialog(context),
            ),
          ),
        ],
      ),
    );
  }
}
