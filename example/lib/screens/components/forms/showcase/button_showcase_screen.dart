import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';
import '../../../../utils/showcase_page_layout.dart';
import '../../../../utils/showcase_section.dart';

class ButtonShowcasePage extends StatelessWidget {
  const ButtonShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    const Widget mailIcon = Icon(SolarLinearIcons.letter);

    return Scaffold(
      appBar: MediaQuery.of(context).size.width >= 1024
          ? null
          : AppBar(
              title: Text(
                'Buttons',
                style: TcTypography.h4.copyWith(color: TcColors.grey800),
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(color: TcColors.grey300.withValues(alpha: 0.5), height: 1.0),
              ),
            ),
      body: ShowcasePageLayout(
        sections: [
          ShowcaseSection(
            title: 'Contained Buttons',
            note:
                'Contained buttons have high visual emphasis, designed for primary actions or terminal confirmation triggers in forms.',
            code: '''TcButton(
  label: 'Primary',
  color: TcColors.primaryMain,
  onPressed: () {},
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCard(
                  context,
                  labelText: 'Base',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      const TcButton(
                        label: 'Disabled',
                        color: TcColors.primaryMain,
                        onPressed: null,
                      ),
                      TcButton(label: 'Link', color: TcColors.grey900, onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Colors',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcButton(label: 'Info', color: TcColors.infoMain, onPressed: () {}),
                      TcButton(
                        label: 'Success',
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Warning',
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcButton(label: 'Error', color: TcColors.errorMain, onPressed: () {}),
                      TcButton(label: 'Black', color: TcColors.grey900, onPressed: () {}),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: TcColors.grey200),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: TcButton(
                          label: 'White',
                          color: TcColors.white,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Custom Colors',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Purple',
                        color: Colors.purple,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Pink',
                        color: Colors.pink,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Orange',
                        color: Colors.orange,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Teal',
                        color: Colors.teal,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'With icon & loading',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Icon left',
                        color: TcColors.errorMain,
                        icon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Icon right',
                        color: TcColors.errorMain,
                        trailingIcon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading',
                        color: TcColors.grey800,
                        loading: true,
                        loadingPosition: TcButtonLoadingPosition.center,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading...',
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Loading...',
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Start',
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Start',
                        loadingPosition: TcButtonLoadingPosition.start,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'End',
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'End',
                        loadingPosition: TcButtonLoadingPosition.end,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            color: TcColors.infoMain,
                            size: TcButtonSize.small,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            color: TcColors.infoMain,
                            size: TcButtonSize.medium,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            color: TcColors.infoMain,
                            size: TcButtonSize.large,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            color: TcColors.infoMain,
                            size: TcButtonSize.xLarge,
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            color: TcColors.grey800,
                            size: TcButtonSize.small,
                            loading: true,
                            loadingLabel: 'Small',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            color: TcColors.grey800,
                            size: TcButtonSize.medium,
                            loading: true,
                            loadingLabel: 'Medium',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            color: TcColors.grey800,
                            size: TcButtonSize.large,
                            loading: true,
                            loadingLabel: 'Large',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            color: TcColors.grey800,
                            size: TcButtonSize.xLarge,
                            loading: true,
                            loadingLabel: 'XLarge',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Outlined Buttons',
            note:
                'Outlined buttons feature medium emphasis. Best suited for secondary actions, dashboard filters, or cancel buttons.',
            code: '''TcButton(
  label: 'Primary',
  variant: TcButtonVariant.outlined,
  color: TcColors.primaryMain,
  onPressed: () {},
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCard(
                  context,
                  labelText: 'Base',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      const TcButton(
                        label: 'Disabled',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.primaryMain,
                        onPressed: null,
                      ),
                      TcButton(
                        label: 'Link',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Colors',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Info',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Success',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Warning',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Error',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Black',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'With icon & loading',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Icon left',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.errorMain,
                        icon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Icon right',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.errorMain,
                        trailingIcon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        loading: true,
                        loadingPosition: TcButtonLoadingPosition.center,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading...',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Loading...',
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Start',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Start',
                        loadingPosition: TcButtonLoadingPosition.start,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'End',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'End',
                        loadingPosition: TcButtonLoadingPosition.end,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.infoMain,
                            size: TcButtonSize.small,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.infoMain,
                            size: TcButtonSize.medium,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.infoMain,
                            size: TcButtonSize.large,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.infoMain,
                            size: TcButtonSize.xLarge,
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.grey800,
                            size: TcButtonSize.small,
                            loading: true,
                            loadingLabel: 'Small',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.grey800,
                            size: TcButtonSize.medium,
                            loading: true,
                            loadingLabel: 'Medium',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.grey800,
                            size: TcButtonSize.large,
                            loading: true,
                            loadingLabel: 'Large',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.outlined,
                            color: TcColors.grey800,
                            size: TcButtonSize.xLarge,
                            loading: true,
                            loadingLabel: 'XLarge',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Text Buttons',
            note:
                'Text buttons are used for low emphasis actions, inline link selections, or card footers.',
            code: '''TcButton(
  label: 'Primary',
  variant: TcButtonVariant.text,
  color: TcColors.primaryMain,
  onPressed: () {},
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCard(
                  context,
                  labelText: 'Base',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.text,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.text,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      const TcButton(
                        label: 'Disabled',
                        variant: TcButtonVariant.text,
                        color: TcColors.primaryMain,
                        onPressed: null,
                      ),
                      TcButton(
                        label: 'Link',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Colors',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.text,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.text,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Info',
                        variant: TcButtonVariant.text,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Success',
                        variant: TcButtonVariant.text,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Warning',
                        variant: TcButtonVariant.text,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Error',
                        variant: TcButtonVariant.text,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Black',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'With icon & loading',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Icon left',
                        variant: TcButtonVariant.text,
                        color: TcColors.errorMain,
                        icon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Icon right',
                        variant: TcButtonVariant.text,
                        color: TcColors.errorMain,
                        trailingIcon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        loading: true,
                        loadingPosition: TcButtonLoadingPosition.center,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading...',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Loading...',
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Start',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Start',
                        loadingPosition: TcButtonLoadingPosition.start,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'End',
                        variant: TcButtonVariant.text,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'End',
                        loadingPosition: TcButtonLoadingPosition.end,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.text,
                            color: TcColors.infoMain,
                            size: TcButtonSize.small,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.text,
                            color: TcColors.infoMain,
                            size: TcButtonSize.medium,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.text,
                            color: TcColors.infoMain,
                            size: TcButtonSize.large,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.text,
                            color: TcColors.infoMain,
                            size: TcButtonSize.xLarge,
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.text,
                            color: TcColors.grey800,
                            size: TcButtonSize.small,
                            loading: true,
                            loadingLabel: 'Small',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.text,
                            color: TcColors.grey800,
                            size: TcButtonSize.medium,
                            loading: true,
                            loadingLabel: 'Medium',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.text,
                            color: TcColors.grey800,
                            size: TcButtonSize.large,
                            loading: true,
                            loadingLabel: 'Large',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.text,
                            color: TcColors.grey800,
                            size: TcButtonSize.xLarge,
                            loading: true,
                            loadingLabel: 'XLarge',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowcaseSection(
            title: 'Soft Buttons',
            note:
                'Soft buttons provide an elegant semi-transparent background tint, blending primary colors softly on layouts.',
            code: '''TcButton(
  label: 'Primary',
  variant: TcButtonVariant.soft,
  color: TcColors.primaryMain,
  onPressed: () {},
)''',
            overview: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCard(
                  context,
                  labelText: 'Base',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      const TcButton(
                        label: 'Disabled',
                        variant: TcButtonVariant.soft,
                        color: TcColors.primaryMain,
                        onPressed: null,
                      ),
                      TcButton(
                        label: 'Link',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Colors',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Inherit',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Primary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Secondary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Info',
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Success',
                        variant: TcButtonVariant.soft,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Warning',
                        variant: TcButtonVariant.soft,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Error',
                        variant: TcButtonVariant.soft,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Black',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'With icon & loading',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcButton(
                        label: 'Icon left',
                        variant: TcButtonVariant.soft,
                        color: TcColors.errorMain,
                        icon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Icon right',
                        variant: TcButtonVariant.soft,
                        color: TcColors.errorMain,
                        trailingIcon: mailIcon,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        loading: true,
                        loadingPosition: TcButtonLoadingPosition.center,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Loading...',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Loading...',
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'Start',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'Start',
                        loadingPosition: TcButtonLoadingPosition.start,
                        onPressed: () {},
                      ),
                      TcButton(
                        label: 'End',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        loading: true,
                        loadingLabel: 'End',
                        loadingPosition: TcButtonLoadingPosition.end,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.soft,
                            color: TcColors.infoMain,
                            size: TcButtonSize.small,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.soft,
                            color: TcColors.infoMain,
                            size: TcButtonSize.medium,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.soft,
                            color: TcColors.infoMain,
                            size: TcButtonSize.large,
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.soft,
                            color: TcColors.infoMain,
                            size: TcButtonSize.xLarge,
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TcButton(
                            label: 'Small',
                            variant: TcButtonVariant.soft,
                            color: TcColors.grey800,
                            size: TcButtonSize.small,
                            loading: true,
                            loadingLabel: 'Small',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Medium',
                            variant: TcButtonVariant.soft,
                            color: TcColors.grey800,
                            size: TcButtonSize.medium,
                            loading: true,
                            loadingLabel: 'Medium',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'Large',
                            variant: TcButtonVariant.soft,
                            color: TcColors.grey800,
                            size: TcButtonSize.large,
                            loading: true,
                            loadingLabel: 'Large',
                            onPressed: () {},
                          ),
                          TcButton(
                            label: 'XLarge',
                            variant: TcButtonVariant.soft,
                            color: TcColors.grey800,
                            size: TcButtonSize.xLarge,
                            loading: true,
                            loadingLabel: 'XLarge',
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // ===========================================================================
                // ICON BUTTONS
                // ===========================================================================
                Text('Icon button', style: TcTypography.h5.copyWith(color: TcColors.grey700)),
                const SizedBox(height: 30),
                _buildCard(
                  context,
                  labelText: 'Base',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      TcIconButton(icon: mailIcon, onPressed: () {}),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      const TcIconButton(icon: mailIcon, onPressed: null),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Colors',
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      TcIconButton(icon: mailIcon, onPressed: () {}),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcIconButton(
                          icon: mailIcon, color: TcColors.infoMain, onPressed: () {}),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        variant: TcButtonVariant.outlined,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        variant: TcButtonVariant.outlined,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        variant: TcButtonVariant.outlined,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'With animate',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.errorMain,
                        animate: true,
                        onPressed: () {},
                      ),
                      TcIconButton(
                        icon: mailIcon,
                        color: TcColors.errorMain,
                        size: TcButtonSize.large,
                        animate: true,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Disabled',
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      const TcIconButton(icon: mailIcon, onPressed: null),
                      TcIconButton(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        onPressed: null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // ===========================================================================
                // FAB BUTTONS
                // ===========================================================================
                Text('Fab button', style: TcTypography.h5.copyWith(color: TcColors.grey700)),
                const SizedBox(height: 30),
                _buildCard(
                  context,
                  labelText: 'Circular',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(icon: mailIcon, color: TcColors.grey800, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.grey900, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.primaryMain, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.secondaryMain, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.infoMain, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.successMain, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.warningMain, onPressed: () {}),
                      TcFab(icon: mailIcon, color: TcColors.errorMain, onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Extended',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        label: 'Default',
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Inherit',
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Primary',
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Secondary',
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Info',
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Success',
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Warning',
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Error',
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Small',
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Medium',
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Large',
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Outlined FABs
                _buildCard(
                  context,
                  labelText: 'Circular',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Extended',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        label: 'Default',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Inherit',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Primary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Secondary',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Info',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Success',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Warning',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Error',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Small',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Medium',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Large',
                        variant: TcButtonVariant.outlined,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Disabled',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                          icon: mailIcon, variant: TcButtonVariant.outlined, onPressed: null),
                      TcFab(
                        icon: mailIcon,
                        label: 'Disabled',
                        variant: TcButtonVariant.outlined,
                        onPressed: null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Soft FABs
                _buildCard(
                  context,
                  labelText: 'Circular',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Extended',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        label: 'Default',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey800,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Inherit',
                        variant: TcButtonVariant.soft,
                        color: TcColors.grey900,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Primary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.primaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Secondary',
                        variant: TcButtonVariant.soft,
                        color: TcColors.secondaryMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Info',
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Success',
                        variant: TcButtonVariant.soft,
                        color: TcColors.successMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Warning',
                        variant: TcButtonVariant.soft,
                        color: TcColors.warningMain,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Error',
                        variant: TcButtonVariant.soft,
                        color: TcColors.errorMain,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildCard(
                  context,
                  labelText: 'Sizes',
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Small',
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.small,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Medium',
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.medium,
                        onPressed: () {},
                      ),
                      TcFab(
                        icon: mailIcon,
                        label: 'Large',
                        variant: TcButtonVariant.soft,
                        color: TcColors.infoMain,
                        size: TcButtonSize.large,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, {required Widget child, String? labelText}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? theme.cardColor : TcColors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (labelText != null) ...[
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 16.0),
              child: Text(
                labelText,
                style: TcTypography.overline.copyWith(
                  color: isDark ? Colors.white38 : TcColors.grey700,
                  fontSize: 11,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Divider(height: 20, thickness: 1, color: theme.dividerColor.withValues(alpha: 0.5)),
          ],
          Padding(
            padding: EdgeInsets.only(
              left: 20.0,
              right: 20.0,
              top: labelText == null ? 20.0 : 0,
              bottom: 20.0,
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}
