import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class SnackbarShowcasePage extends StatelessWidget {
  const SnackbarShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Snackbar & Toast',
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
            title: 'Component Variants',
            note: 'TcSnackbar is a toast notification widget. Available in five variants: minimal (default), info, success, warning, error.',
            code: '''TcSnackbar(
  message: 'Success! Your changes were saved.',
  variant: TcSnackbarVariant.success,
)''',
            overview: SizedBox(
              width: 500,
              child: Column(
                children: const [
                  TcSnackbar(
                    message: 'This is a default dark minimal snackbar',
                    variant: TcSnackbarVariant.minimal,
                  ),
                  SizedBox(height: 12),
                  TcSnackbar(
                    message: 'This is an info status notification',
                    variant: TcSnackbarVariant.info,
                  ),
                  SizedBox(height: 12),
                  TcSnackbar(
                    message: 'Success! Your changes were saved.',
                    variant: TcSnackbarVariant.success,
                  ),
                  SizedBox(height: 12),
                  TcSnackbar(
                    message: 'Warning: Please review your billing info.',
                    variant: TcSnackbarVariant.warning,
                  ),
                  SizedBox(height: 12),
                  TcSnackbar(
                    message: 'Error: Connection lost. Retry again.',
                    variant: TcSnackbarVariant.error,
                  ),
                ],
              ),
            ),
          ),
          ShowcaseSection(
            title: 'Action Button and Close Triggers',
            note: 'Attach interactive TextButtons as actions or add onClose callbacks to trigger right-aligned close icons.',
            code: '''TcSnackbar(
  message: 'Event has been created',
  action: TextButton(
    onPressed: () {},
    child: Text('Undo'),
  ),
)''',
            overview: SizedBox(
              width: 500,
              child: Column(
                children: [
                  TcSnackbar(
                    message: 'Event has been created',
                    variant: TcSnackbarVariant.minimal,
                    action: TextButton(
                      onPressed: () {},
                      child: const Text('Undo', style: TextStyle(color: TcColors.primaryLight, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TcSnackbar(
                    message: 'File uploaded successfully.',
                    title: 'Upload Status',
                    variant: TcSnackbarVariant.success,
                    onClose: () {},
                  ),
                ],
              ),
            ),
          ),
          ShowcaseSection(
            title: 'Interactive Overlay Triggers',
            note: 'Call TcSnackbar.show(context) statically to spawn temporary toast overlays floating on top of all widgets.',
            code: '''TcSnackbar.show(
  context,
  variant: TcSnackbarVariant.success,
  message: 'Event created!',
)''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                TcButton(
                  label: 'Trigger Minimal',
                  variant: TcButtonVariant.soft,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      message: 'Event has been created',
                    );
                  },
                ),
                TcButton(
                  label: 'Trigger Success',
                  color: TcColors.successMain,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      variant: TcSnackbarVariant.success,
                      message: 'Data successfully synchronized!',
                    );
                  },
                ),
                TcButton(
                  label: 'Trigger Warning',
                  color: TcColors.warningMain,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      variant: TcSnackbarVariant.warning,
                      message: 'Connection strength is poor.',
                    );
                  },
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Floating Positions',
            note: 'Pass alignment options to show notifications at the top, bottom (default), or center coordinates of the screen.',
            code: '''TcSnackbar.show(
  context,
  alignment: Alignment.topCenter,
  message: 'Top notifications',
)''',
            overview: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                TcButton(
                  label: 'Top Center',
                  variant: TcButtonVariant.outlined,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      alignment: Alignment.topCenter,
                      message: 'Displayed at Top Center',
                    );
                  },
                ),
                TcButton(
                  label: 'Center Screen',
                  variant: TcButtonVariant.outlined,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      alignment: Alignment.center,
                      message: 'Displayed at Center Screen',
                    );
                  },
                ),
                TcButton(
                  label: 'Bottom Center',
                  variant: TcButtonVariant.outlined,
                  onPressed: () {
                    TcSnackbar.show(
                      context,
                      alignment: Alignment.bottomCenter,
                      message: 'Displayed at Bottom Center',
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
