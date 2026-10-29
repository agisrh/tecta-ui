import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// A premium, highly customizable Choice Chip component for single selection indicators.
///
/// Features:
/// - Smooth state transition when selected/unselected.
/// - Custom selected icon options (custom checkmark or none).
/// - Inherits premium styles and supports all custom style overrides for font, border, background, and sizing.
class TcChoiceChip extends StatelessWidget {
  /// The main text label displayed inside the chip.
  final String label;

  /// Whether this chip option is currently selected.
  final bool selected;

  /// Callback when the selection state of the chip changes.
  final ValueChanged<bool>? onSelected;

  /// Optional leading icon widget.
  final Widget? icon;

  /// Optional leading avatar widget.
  final Widget? avatar;

  /// Custom theme color for the chip when selected.
  final Color? color;

  /// The size of the chip. Defaults to [TcChipSize.medium].
  final TcChipSize size;

  /// Whether the chip option is interactive. Defaults to true.
  final bool isEnabled;

  /// Whether to show the selection indicator icon when selected. Defaults to true.
  final bool showSelectedIcon;

  /// The icon to display when selected. Defaults to check icon if null.
  final Widget? selectedIcon;

  // ===========================================================================
  // DYNAMIC STYLE OVERRIDES
  // ===========================================================================

  /// Custom background color override when selected.
  final Color? selectedBackgroundColor;

  /// Custom background color override when unselected.
  final Color? unselectedBackgroundColor;

  /// Custom text and icon color override when selected.
  final Color? selectedTextColor;

  /// Custom text and icon color override when unselected.
  final Color? unselectedTextColor;

  /// Custom border color override when selected.
  final Color? selectedBorderColor;

  /// Custom border color override when unselected.
  final Color? unselectedBorderColor;

  /// Custom border radius override. Defaults to pill shape.
  final BorderRadiusGeometry? borderRadius;

  /// Custom padding inside the chip.
  final EdgeInsetsGeometry? padding;

  /// Custom text style override for the label.
  final TextStyle? labelStyle;

  /// Custom height override.
  final double? height;

  /// Custom border width override.
  final double? borderWidth;

  /// Custom spacing between elements inside the chip.
  final double? spacing;

  /// Creates a [TcChoiceChip] selector option.
  const TcChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.avatar,
    this.icon,
    this.color,
    this.size = TcChipSize.medium,
    this.isEnabled = true,
    this.showSelectedIcon = true,
    this.selectedIcon,
    this.selectedBackgroundColor,
    this.unselectedBackgroundColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.selectedBorderColor,
    this.unselectedBorderColor,
    this.borderRadius,
    this.padding,
    this.labelStyle,
    this.height,
    this.borderWidth,
    this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    // Resolve dynamic styling based on state
    final Color? activeBgColor = selected ? selectedBackgroundColor : unselectedBackgroundColor;
    final Color? activeTextColor = selected ? selectedTextColor : unselectedTextColor;
    final Color? activeBorderColor = selected ? selectedBorderColor : unselectedBorderColor;

    // Resolve dynamic icon
    Widget? activeIcon = icon;
    if (selected && showSelectedIcon) {
      activeIcon = selectedIcon ?? icon ?? const Icon(Icons.check_rounded);
    }

    return TcChip(
      label: label,
      avatar: avatar,
      icon: activeIcon,
      onTap: isEnabled && onSelected != null ? () => onSelected!(!selected) : null,
      variant: selected ? TcChipVariant.filled : TcChipVariant.outlined,
      color: selected ? color : null,
      size: size,
      isEnabled: isEnabled,
      backgroundColor: activeBgColor,
      textColor: activeTextColor,
      borderColor: activeBorderColor,
      borderRadius: borderRadius,
      padding: padding,
      labelStyle: labelStyle,
      height: height,
      borderWidth: borderWidth,
      spacing: spacing,
    );
  }
}

/// A premium Choice Chip Group component that supports single or multiple selection.
///
/// Features:
/// - Automatically handles single-select and multi-select modes.
/// - Arranges choice chips in a responsive [Wrap] layout or a horizontal scrollable view.
/// - Full layout and styling customization for child chips.
class TcChoiceChipGroup<T> extends StatelessWidget {
  /// List of options of type [T] to display.
  final List<T> options;

  /// String label generator function for each option.
  final String Function(T) labelBuilder;

  /// The list of currently selected values.
  final List<T> selectedValues;

  /// Callback triggered when the list of selected values changes.
  final ValueChanged<List<T>>? onSelectionChanged;

  /// Whether to allow multi-selection. Defaults to false (single selection).
  final bool isMultiSelect;

  /// Whether the chip options should scroll horizontally sideways instead of wrapping down.
  /// Defaults to false (wraps down).
  final bool isScrollable;

  /// Whether to show the selection indicator icon when a chip is selected. Defaults to true.
  final bool showSelectedIcon;

  /// Custom icon to display on selected chips. Defaults to check icon if null.
  final Widget? selectedIcon;

  /// Horizontal spacing between chips. Defaults to 8.0.
  final double spacing;

  /// Vertical spacing between lines of chips (only applicable if [isScrollable] is false).
  /// Defaults to 8.0.
  final double runSpacing;

  /// Custom theme color for active chips.
  final Color? color;

  /// The size variant of the chips. Defaults to [TcChipSize.medium].
  final TcChipSize size;

  /// Whether all chips in the group are interactive. Defaults to true.
  final bool isEnabled;

  /// Padding applied around the outer container of the group.
  /// Useful for adding left/right margin to scrollable groups.
  final EdgeInsetsGeometry? outerPadding;

  // ===========================================================================
  // DYNAMIC STYLE OVERRIDES FOR CHILDREN
  // ===========================================================================

  /// Custom background color override when selected.
  final Color? selectedBackgroundColor;

  /// Custom background color override when unselected.
  final Color? unselectedBackgroundColor;

  /// Custom text and icon color override when selected.
  final Color? selectedTextColor;

  /// Custom text and icon color override when unselected.
  final Color? unselectedTextColor;

  /// Custom border color override when selected.
  final Color? selectedBorderColor;

  /// Custom border color override when unselected.
  final Color? unselectedBorderColor;

  /// Custom border radius override. Defaults to pill shape.
  final BorderRadiusGeometry? borderRadius;

  /// Custom padding inside each chip.
  final EdgeInsetsGeometry? padding;

  /// Custom text style override for the label.
  final TextStyle? labelStyle;

  /// Custom height override.
  final double? height;

  /// Custom border width override.
  final double? borderWidth;

  /// Custom spacing between elements inside each chip.
  final double? chipSpacing;

  /// Creates a [TcChoiceChipGroup].
  const TcChoiceChipGroup({
    super.key,
    required this.options,
    required this.labelBuilder,
    required this.selectedValues,
    this.onSelectionChanged,
    this.isMultiSelect = false,
    this.isScrollable = false,
    this.showSelectedIcon = true,
    this.selectedIcon,
    this.spacing = 8.0,
    this.runSpacing = 8.0,
    this.color,
    this.size = TcChipSize.medium,
    this.isEnabled = true,
    this.outerPadding,
    this.selectedBackgroundColor,
    this.unselectedBackgroundColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.selectedBorderColor,
    this.unselectedBorderColor,
    this.borderRadius,
    this.padding,
    this.labelStyle,
    this.height,
    this.borderWidth,
    this.chipSpacing,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> chips = options.map((option) {
      final isSelected = selectedValues.contains(option);
      return TcChoiceChip(
        label: labelBuilder(option),
        selected: isSelected,
        color: color,
        size: size,
        isEnabled: isEnabled,
        showSelectedIcon: showSelectedIcon,
        selectedIcon: selectedIcon,
        selectedBackgroundColor: selectedBackgroundColor,
        unselectedBackgroundColor: unselectedBackgroundColor,
        selectedTextColor: selectedTextColor,
        unselectedTextColor: unselectedTextColor,
        selectedBorderColor: selectedBorderColor,
        unselectedBorderColor: unselectedBorderColor,
        borderRadius: borderRadius,
        padding: padding,
        labelStyle: labelStyle,
        height: height,
        borderWidth: borderWidth,
        spacing: chipSpacing,
        onSelected: onSelectionChanged == null
            ? null
            : (selected) {
                final newSelection = List<T>.from(selectedValues);
                if (isMultiSelect) {
                  if (selected) {
                    newSelection.add(option);
                  } else {
                    newSelection.remove(option);
                  }
                } else {
                  newSelection.clear();
                  if (selected) {
                    newSelection.add(option);
                  }
                }
                onSelectionChanged!(newSelection);
              },
      );
    }).toList();

    if (isScrollable) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: outerPadding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: chips.asMap().entries.map((entry) {
            final index = entry.key;
            final chip = entry.value;
            final isLast = index == chips.length - 1;
            return Padding(
              padding: EdgeInsets.only(right: isLast ? 0.0 : spacing),
              child: chip,
            );
          }).toList(),
        ),
      );
    }

    Widget content = Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      children: chips,
    );

    if (outerPadding != null) {
      content = Padding(padding: outerPadding!, child: content);
    }

    return content;
  }
}
