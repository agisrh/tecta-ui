import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// Data model representing a single segment option in [TcSegmentedControl].
class TcSegmentedOption {
  /// The text label.
  final String label;

  /// Optional icon.
  final IconData? icon;

  /// Optional trailing widget (such as a badge, count label, or indicator).
  final Widget? trailing;

  /// Custom inner padding for this specific segment option.
  /// Overrides [TcSegmentedControl.itemPadding].
  final EdgeInsetsGeometry? padding;

  /// Custom text style for this segment option when inactive.
  /// Overrides [TcSegmentedControl.textStyle].
  final TextStyle? textStyle;

  /// Custom text style for this segment option when active/selected.
  /// Overrides [TcSegmentedControl.selectedTextStyle].
  final TextStyle? selectedTextStyle;

  /// Custom text/icon color for this specific option when inactive.
  /// Overrides [TcSegmentedControl.textColor].
  final Color? textColor;

  /// Custom text/icon color for this specific option when active/selected.
  /// Overrides [TcSegmentedControl.selectedTextColor].
  final Color? selectedTextColor;

  const TcSegmentedOption({
    required this.label,
    this.icon,
    this.trailing,
    this.padding,
    this.textStyle,
    this.selectedTextStyle,
    this.textColor,
    this.selectedTextColor,
  });
}

/// A premium, highly customizable Segmented Control component with smooth sliding animations.
class TcSegmentedControl extends StatefulWidget {
  /// List of segment options.
  final List<TcSegmentedOption> options;

  /// The index of the currently selected segment.
  final int selectedIndex;

  /// Callback when a segment is selected.
  final ValueChanged<int> onValueChanged;

  /// Custom background color of the outer container.
  final Color? backgroundColor;

  /// Custom background color of the active sliding indicator.
  final Color? indicatorColor;

  /// Custom text/icon color of inactive segments.
  final Color? textColor;

  /// Custom text/icon color of the active/selected segment.
  final Color? selectedTextColor;

  /// Custom text style for inactive labels.
  final TextStyle? textStyle;

  /// Custom text style for the active/selected label.
  final TextStyle? selectedTextStyle;

  /// Border radius of the segmented control. Defaults to 12.0.
  final BorderRadiusGeometry? borderRadius;

  /// Whether the segmented control is interactive. Defaults to true.
  final bool isEnabled;

  /// Custom height of each segment option. Defaults to 38.0.
  final double? height;

  /// Custom padding around the segmented control. Defaults to 4.0.
  final double? outerPadding;

  /// Custom inner padding for each segment option item.
  final EdgeInsetsGeometry? itemPadding;

  /// Custom border radius of the active sliding indicator.
  /// If not specified, falls back to [borderRadius] or 8.0.
  final BorderRadiusGeometry? indicatorBorderRadius;

  /// Layout direction of each segment option (horizontal or vertical).
  /// Defaults to [Axis.horizontal].
  final Axis direction;

  /// Custom background color of inactive segment options.
  final Color? inactiveIndicatorColor;

  /// Custom padding/margin around the active/inactive indicator capsule.
  final EdgeInsetsGeometry? indicatorPadding;

  /// Whether the segmented options should have flexible (adaptive) widths based on text content.
  /// If false, all options will have equal width. Defaults to false.
  final bool isFlexible;

  /// How the options are distributed or aligned horizontally.
  /// Defaults to [MainAxisAlignment.spaceBetween].
  final MainAxisAlignment mainAxisAlignment;

  const TcSegmentedControl({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onValueChanged,
    this.backgroundColor,
    this.indicatorColor,
    this.inactiveIndicatorColor,
    this.indicatorPadding,
    this.textColor,
    this.selectedTextColor,
    this.textStyle,
    this.selectedTextStyle,
    this.borderRadius,
    this.isEnabled = true,
    this.height,
    this.outerPadding,
    this.itemPadding,
    this.indicatorBorderRadius,
    this.direction = Axis.horizontal,
    this.isFlexible = false,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
  }) : assert(options.length >= 2, 'TcSegmentedControl requires at least 2 options.');

  @override
  State<TcSegmentedControl> createState() => _TcSegmentedControlState();
}

class _TcSegmentedControlState extends State<TcSegmentedControl> {
  final GlobalKey _parentKey = GlobalKey();
  late List<GlobalKey> _keys;

  double _indicatorLeft = 0.0;
  double _indicatorWidth = 0.0;

  @override
  void initState() {
    super.initState();
    _initKeys();
    WidgetsBinding.instance.addPostFrameCallback((_) => _updatePosition(animate: false));
  }

  @override
  void didUpdateWidget(covariant TcSegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options.length != widget.options.length) {
      _initKeys();
    }
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        oldWidget.options.length != widget.options.length ||
        oldWidget.isFlexible != widget.isFlexible) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updatePosition());
    }
  }

  void _initKeys() {
    _keys = List.generate(widget.options.length, (_) => GlobalKey());
  }

  void _updatePosition({bool animate = true}) {
    if (!mounted || !widget.isFlexible) return;

    final parentBox = _parentKey.currentContext?.findRenderObject() as RenderBox?;
    if (parentBox == null) return;

    final index = widget.selectedIndex.clamp(0, _keys.length - 1);
    final childBox = _keys[index].currentContext?.findRenderObject() as RenderBox?;

    if (childBox != null) {
      final position = childBox.localToGlobal(Offset.zero, ancestor: parentBox);
      setState(() {
        _indicatorLeft = position.dx;
        _indicatorWidth = childBox.size.width;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Default theme fallback colors
    final defaultBgColor = isDark ? TcColors.grey800 : TcColors.grey200;
    final defaultIndicatorColor = isDark ? TcColors.grey700 : Colors.white;
    final defaultTextColor = isDark ? TcColors.grey400 : TcColors.grey600;
    final defaultSelectedTextColor = isDark ? Colors.white : TcColors.grey900;

    final resolvedBg = TcColors.resolve(context, widget.backgroundColor ?? defaultBgColor);
    final resolvedIndicator =
        TcColors.resolve(context, widget.indicatorColor ?? defaultIndicatorColor);

    final resolvedBorderRadius = widget.borderRadius ?? BorderRadius.circular(12.0);
    final resolvedIndicatorBorderRadius =
        widget.indicatorBorderRadius ?? widget.borderRadius ?? BorderRadius.circular(8.0);
    final double paddingVal = widget.outerPadding ?? 4.0;

    return Opacity(
      opacity: widget.isEnabled ? 1.0 : 0.5,
      child: Container(
        decoration: BoxDecoration(
          color: resolvedBg,
          borderRadius: resolvedBorderRadius,
        ),
        padding: EdgeInsets.all(paddingVal),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double totalWidth = constraints.maxWidth;
            final double segmentWidth = totalWidth / widget.options.length;

            final double leftPos =
                widget.isFlexible ? _indicatorLeft : (widget.selectedIndex * segmentWidth);
            final double widthPos = widget.isFlexible ? _indicatorWidth : segmentWidth;

            // Default inner padding if adaptive width is active
            final defaultItemPadding = widget.isFlexible
                ? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0)
                : const EdgeInsets.symmetric(horizontal: 8.0);

            return Stack(
              key: _parentKey,
              children: [
                // Sliding Active Background Card
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.fastOutSlowIn,
                  left: leftPos,
                  top: 0,
                  bottom: 0,
                  width: widthPos,
                  child: Padding(
                    padding: widget.indicatorPadding ?? EdgeInsets.zero,
                    child: Container(
                      decoration: BoxDecoration(
                        color: resolvedIndicator,
                        borderRadius: resolvedIndicatorBorderRadius,
                        boxShadow: isDark ? null : TcShadows.z1,
                      ),
                    ),
                  ),
                ),
                // Segments Content Row
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: widget.mainAxisAlignment,
                  children: List.generate(widget.options.length, (index) {
                    final option = widget.options[index];
                    final isSelected = widget.selectedIndex == index;

                    final optionTextColor =
                        option.textColor ?? widget.textColor ?? defaultTextColor;
                    final optionSelectedTextColor = option.selectedTextColor ??
                        widget.selectedTextColor ??
                        defaultSelectedTextColor;

                    final resolvedTextLoc = TcColors.resolve(context, optionTextColor);
                    final resolvedSelectedTextLoc =
                        TcColors.resolve(context, optionSelectedTextColor);
                    final itemColor = isSelected ? resolvedSelectedTextLoc : resolvedTextLoc;

                    final defaultStyle = TcTypography.subtitle2.copyWith(
                      fontWeight: FontWeight.w600,
                      color: itemColor,
                    );

                    final optionTextStyle = option.textStyle ?? widget.textStyle;
                    final optionSelectedTextStyle =
                        option.selectedTextStyle ?? widget.selectedTextStyle;
                    final resolvedTextStyle =
                        (isSelected ? optionSelectedTextStyle : optionTextStyle) ?? defaultStyle;

                    Widget itemChild = AnimatedContainer(
                      key: _keys[index],
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.fastOutSlowIn,
                      height: widget.height ?? (widget.direction == Axis.vertical ? 56.0 : 38.0),
                      padding: option.padding ?? widget.itemPadding ?? defaultItemPadding,
                      margin: widget.indicatorPadding ?? EdgeInsets.zero,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.transparent
                            : (widget.inactiveIndicatorColor != null
                                ? TcColors.resolve(context, widget.inactiveIndicatorColor!)
                                : Colors.transparent),
                        borderRadius: resolvedIndicatorBorderRadius,
                        boxShadow: (isSelected || isDark || widget.inactiveIndicatorColor == null)
                            ? const []
                            : TcShadows.z1,
                      ),
                      child: Flex(
                        direction: widget.direction,
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (option.icon != null) ...[
                            Icon(
                              option.icon,
                              size: widget.direction == Axis.vertical ? 20.0 : 16.0,
                              color: itemColor,
                            ),
                            SizedBox(
                              width: widget.direction == Axis.horizontal ? 6.0 : 0.0,
                              height: widget.direction == Axis.vertical ? 4.0 : 0.0,
                            ),
                          ],
                          Text(
                            option.label,
                            style: resolvedTextStyle.copyWith(
                              color: itemColor,
                              fontSize: widget.direction == Axis.vertical ? 12.0 : null,
                            ),
                          ),
                          if (option.trailing != null) ...[
                            SizedBox(
                              width: widget.direction == Axis.horizontal ? 6.0 : 0.0,
                              height: widget.direction == Axis.vertical ? 4.0 : 0.0,
                            ),
                            option.trailing!,
                          ],
                        ],
                      ),
                    );

                    if (widget.isFlexible) {
                      return GestureDetector(
                        onTap: widget.isEnabled ? () => widget.onValueChanged(index) : null,
                        behavior: HitTestBehavior.opaque,
                        child: itemChild,
                      );
                    }

                    return Expanded(
                      child: GestureDetector(
                        onTap: widget.isEnabled ? () => widget.onValueChanged(index) : null,
                        behavior: HitTestBehavior.opaque,
                        child: itemChild,
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
