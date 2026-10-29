import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// Style variants for [TcChip].
enum TcChipVariant {
  /// Solid background with white or dark text.
  filled,
  /// Transparent background with colored border.
  outlined,
  /// Translucent colored background with matching text color.
  soft
}

/// Sizing options for [TcChip].
enum TcChipSize {
  /// Small compact chip.
  small,
  /// Medium standard chip.
  medium
}

/// A premium, highly customizable Chip / Label component for the Tc Design System.
///
/// Features:
/// - Three visual variants: [TcChipVariant.filled] (default), [TcChipVariant.outlined], and [TcChipVariant.soft].
/// - Accept standard Flutter [Color] or pre-defined [TcColors].
/// - Two size presets: [TcChipSize.medium] (default) and [TcChipSize.small].
/// - Support for optional leading [avatar] and [icon] widgets.
/// - Optional delete action ([onDelete]) showing a close button.
/// - Optional click/tap action ([onTap]) with premium ink ripple feedback.
/// - State configurations: [isEnabled] to enable/disable interaction.
class TcChip extends StatelessWidget {
  /// The main text label displayed inside the chip.
  final String label;

  /// Callback when the chip itself is tapped. If null, the chip is non-clickable.
  final VoidCallback? onTap;

  /// Callback when the delete icon is tapped. Shows the delete icon if provided.
  final VoidCallback? onDelete;

  /// Optional custom delete icon widget.
  final Widget? deleteIcon;

  /// Optional leading icon widget (typically an Icon using SolarIcons).
  final Widget? icon;

  /// Optional leading avatar widget (typically [TcAvatar] or [CircleAvatar]).
  final Widget? avatar;

  /// The visual variant style. Defaults to [TcChipVariant.filled].
  final TcChipVariant variant;

  /// Custom theme color for the chip (accepts any Flutter [Color]). If null, falls back to neutral default grey colors.
  final Color? color;

  /// The size variant. Defaults to [TcChipSize.medium].
  final TcChipSize size;

  /// Whether the chip is active and interactive. Defaults to true.
  final bool isEnabled;

  // ===========================================================================
  // DYNAMIC STYLE OVERRIDES
  // ===========================================================================

  /// Custom background color override.
  final Color? backgroundColor;

  /// Custom text and icon color override.
  final Color? textColor;

  /// Custom border color override.
  final Color? borderColor;

  /// Custom delete icon color override.
  final Color? deleteIconColor;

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

  /// Creates a [TcChip] tag or input chip.
  const TcChip({
    super.key,
    required this.label,
    this.onTap,
    this.onDelete,
    this.deleteIcon,
    this.avatar,
    this.icon,
    this.variant = TcChipVariant.filled,
    this.color,
    this.size = TcChipSize.medium,
    this.isEnabled = true,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.deleteIconColor,
    this.borderRadius,
    this.padding,
    this.labelStyle,
    this.height,
    this.borderWidth,
    this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBgColor = _getBgColor(context);
    final defaultTextColor = _getTextColor(context);
    final defaultBorder = _getBorder(context, defaultTextColor);

    final finalBgColor = backgroundColor ?? defaultBgColor;
    final finalTextColor = textColor ?? defaultTextColor;
    final finalBorder = (borderColor != null || borderWidth != null || defaultBorder != null)
        ? Border.all(
            color: borderColor ?? (defaultBorder?.top.color ?? finalTextColor),
            width: borderWidth ?? (defaultBorder?.top.width ?? 1.0),
          )
        : null;
    final finalBorderRadius = borderRadius ?? BorderRadius.circular(50.0);

    // Height & Padding scale
    final double defaultHeight = size == TcChipSize.small ? 24.0 : 32.0;
    final finalHeight = height ?? defaultHeight;

    final double startPadding = avatar != null
        ? 4.0
        : (icon != null ? 8.0 : (size == TcChipSize.small ? 8.0 : 12.0));
    final double endPadding = onDelete != null ? 4.0 : (size == TcChipSize.small ? 8.0 : 12.0);

    final finalPadding = padding ?? EdgeInsets.only(left: startPadding, right: endPadding);

    // Label Font Size
    final TextStyle defaultLabelStyle = size == TcChipSize.small
        ? TcTypography.caption.copyWith(fontWeight: FontWeight.w500)
        : TcTypography.body2.copyWith(fontWeight: FontWeight.w500);

    final finalLabelStyle = (labelStyle ?? defaultLabelStyle).copyWith(color: finalTextColor);

    // Render leading widget
    Widget? leadingWidget;
    if (avatar != null) {
      Widget finalAvatar = avatar!;
      if (finalAvatar is TcAvatar) {
        final avatarBg =
            finalAvatar.backgroundColor ?? _getAvatarBgColor(context, finalBgColor, finalTextColor);
        final avatarText =
            finalAvatar.textColor ?? _getAvatarTextColor(context, finalBgColor, finalTextColor);
        finalAvatar = TcAvatar(
          key: finalAvatar.key,
          image: finalAvatar.image,
          text: finalAvatar.text,
          icon: finalAvatar.icon,
          size: size == TcChipSize.small ? 18.0 : 24.0,
          shape: finalAvatar.shape,
          badge: finalAvatar.badge,
          backgroundColor: avatarBg,
          textColor: avatarText,
          border: finalAvatar.border,
          borderRadius: finalAvatar.borderRadius,
          textStyle: finalAvatar.textStyle,
        );
      }
      leadingWidget = SizedBox(
        width: size == TcChipSize.small ? 18.0 : 24.0,
        height: size == TcChipSize.small ? 18.0 : 24.0,
        child: ClipOval(child: finalAvatar),
      );
    } else if (icon != null) {
      leadingWidget = IconTheme.merge(
        data: IconThemeData(
          color: finalTextColor,
          size: size == TcChipSize.small ? 14.0 : 18.0,
        ),
        child: icon!,
      );
    }

    final Color activeColor = color != null ? TcColors.resolve(context, color!) : Theme.of(context).colorScheme.primary;

    // Render delete action
    Widget? trailingWidget;
    if (onDelete != null) {
      trailingWidget = Semantics(
        button: true,
        label: 'Delete $label',
        child: GestureDetector(
          onTap: isEnabled ? onDelete : null,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.0),
            child:
                deleteIcon ??
                Container(
                  width: size == TcChipSize.small ? 14.0 : 16.0,
                  height: size == TcChipSize.small ? 14.0 : 16.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: variant == TcChipVariant.filled
                        ? (color == null
                            ? Colors.black.withValues(alpha: 0.12)
                            : (activeColor.computeLuminance() > 0.5
                                ? Colors.black.withValues(alpha: 0.12)
                                : Colors.white.withValues(alpha: 0.2)))
                        : finalTextColor.withValues(alpha: 0.12),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.close,
                      size: size == TcChipSize.small ? 8.0 : 10.0,
                      color: variant == TcChipVariant.filled
                          ? (activeColor.computeLuminance() > 0.5 ? finalTextColor : Colors.white)
                          : finalTextColor,
                    ),
                  ),
                ),
          ),
        ),
      );
    }

    // Main chip layout
    Widget chipContent = Material(
      color: finalBgColor,
      shape: RoundedRectangleBorder(
        borderRadius: finalBorderRadius,
        side: finalBorder != null
            ? BorderSide(
                color: finalBorder.top.color,
                width: finalBorder.top.width,
                style: finalBorder.top.style,
              )
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        child: Container(
          height: finalHeight,
          padding: finalPadding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (leadingWidget != null) ...[leadingWidget, SizedBox(width: spacing ?? 6.0)],
              Text(label, style: finalLabelStyle),
              if (trailingWidget != null) ...[SizedBox(width: spacing ?? 4.0), trailingWidget],
            ],
          ),
        ),
      ),
    );

    return Opacity(opacity: isEnabled ? 1.0 : 0.48, child: chipContent);
  }

  Color _getBgColor(BuildContext context) {
    final Color activeColor = color != null ? TcColors.resolve(context, color!) : Theme.of(context).colorScheme.primary;

    switch (variant) {
      case TcChipVariant.filled:
        if (color == null) {
          return TcColors.grey200;
        }
        return activeColor;
      case TcChipVariant.outlined:
        return Colors.transparent;
      case TcChipVariant.soft:
        if (color == null) {
          return TcColors.grey500.withValues(alpha: 0.08);
        }
        return activeColor.withValues(alpha: 0.12);
    }
  }

  Color _getTextColor(BuildContext context) {
    final Color activeColor = color != null ? TcColors.resolve(context, color!) : Theme.of(context).colorScheme.primary;

    switch (variant) {
      case TcChipVariant.filled:
        if (color == null) {
          return TcColors.grey800;
        }
        if (color == TcColors.warningMain) {
          return TcColors.warningDarker;
        }
        return activeColor.computeLuminance() > 0.5 ? TcColors.grey900 : TcColors.white;
      case TcChipVariant.outlined:
        if (color == null) {
          return TcColors.grey800;
        }
        return activeColor;
      case TcChipVariant.soft:
        if (color == null) {
          return TcColors.grey800;
        }
        return activeColor.computeLuminance() > 0.5 ? TcColors.grey900 : activeColor;
    }
  }

  Border? _getBorder(BuildContext context, Color fallbackColor) {
    if (variant == TcChipVariant.outlined) {
      if (color == null) {
        return Border.all(color: TcColors.grey300.withValues(alpha: 0.6));
      }
      return Border.all(color: fallbackColor.withValues(alpha: 0.24));
    }
    return null;
  }

  Color _getAvatarBgColor(BuildContext context, Color chipBg, Color chipText) {
    final Color activeColor = color != null ? TcColors.resolve(context, color!) : Theme.of(context).colorScheme.primary;

    if (variant == TcChipVariant.filled) {
      if (color == null) {
        return Colors.black.withValues(alpha: 0.16);
      }
      if (activeColor == TcColors.grey900 ||
          activeColor == TcColors.secondaryMain ||
          activeColor == TcColors.errorMain) {
        return Colors.white.withValues(alpha: 0.24);
      }
      return Colors.black.withValues(alpha: 0.16);
    } else {
      if (color == null) {
        return TcColors.grey500;
      }
      return activeColor;
    }
  }

  Color _getAvatarTextColor(BuildContext context, Color chipBg, Color chipText) {
    if (variant == TcChipVariant.filled) {
      return chipText;
    } else {
      if (color == TcColors.warningMain) {
        return TcColors.warningDarker;
      }
      return TcColors.white;
    }
  }
}
