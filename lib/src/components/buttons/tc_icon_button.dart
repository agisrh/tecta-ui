import 'package:flutter/material.dart';
import 'package:tecta_ui/tecta_ui.dart';

/// A premium circular icon-only button.
///
/// Features:
/// - Supports all four visual variants: `text` (default), `contained`, `outlined`, `soft`.
/// - Nine color themes including semantic and brand colors.
/// - Four size presets with full dynamic override for diameter and icon size.
/// - Micro-animations for hover/press scale transitions when `animate: true`.
/// - Fully dynamic style overrides: backgroundColor, iconColor, borderColor,
///   borderWidth, diameter, iconSize, splashColor, tooltip.
class TcIconButton extends StatefulWidget {
  /// The icon widget to display.
  final Widget icon;

  /// Callback when button is pressed. If null, the button is disabled.
  final VoidCallback? onPressed;

  /// Theme color of the icon button. Defaults to [TcColors.grey800].
  final Color color;

  /// Size of the button. Defaults to [TcButtonSize.medium].
  final TcButtonSize size;

  /// Visual variant. Defaults to [TcButtonVariant.text].
  final TcButtonVariant variant;

  /// Whether to enable custom micro-animations (e.g. scale feedback on hover/press).
  final bool animate;

  // ===========================================================================
  // DYNAMIC STYLING OVERRIDES
  // ===========================================================================

  /// Custom background color override.
  final Color? backgroundColor;

  /// Custom icon color override.
  final Color? iconColor;

  /// Custom border color override.
  final Color? borderColor;

  /// Custom border width. Defaults to `1.0`.
  final double? borderWidth;

  /// Custom diameter override (the total width/height of the circular button).
  final double? diameter;

  /// Custom icon size override (the icon's intrinsic size inside the circle).
  final double? iconSizeOverride;

  /// Custom splash color override.
  final Color? splashColor;

  /// Optional tooltip shown on long-press.
  final String? tooltip;

  /// Creates a [TcIconButton] component.
  const TcIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.color = TcColors.grey800,
    this.size = TcButtonSize.medium,
    this.variant = TcButtonVariant.text,
    this.animate = false,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.borderWidth,
    this.diameter,
    this.iconSizeOverride,
    this.splashColor,
    this.tooltip,
  });

  @override
  State<TcIconButton> createState() => _TcIconButtonState();
}

class _TcIconButtonState extends State<TcIconButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  bool get _isEnabled => widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final double resolvedDiameter = widget.diameter ?? _getDefaultDiameter();
    final double resolvedIconSize = widget.iconSizeOverride ?? _getDefaultIconSize();
    final double resolvedBorderWidth = widget.borderWidth ?? 1.0;

    // 1. Resolve Colors
    final bgColor = widget.backgroundColor ?? _getBgColor(context);
    final contentColor = widget.iconColor ?? _getContentColor(context);
    final borderCol = widget.borderColor ?? _getBorderColor(contentColor);
    final resolvedSplashColor = widget.splashColor ?? contentColor.withValues(alpha: 0.12);

    Widget innerIcon = IconTheme(
      data: IconThemeData(color: contentColor, size: resolvedIconSize),
      child: widget.icon,
    );

    // Apply scale animation if animated
    if (widget.animate && _isEnabled) {
      double scale = 1.0;
      if (_isPressed) {
        scale = 0.92;
      } else if (_isHovered) {
        scale = 1.08;
      }
      innerIcon = AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        child: innerIcon,
      );
    }

    Widget buttonContent = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: resolvedDiameter,
      height: resolvedDiameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _isEnabled ? bgColor : _getDisabledBgColor(),
        border: borderCol != null ? Border.all(color: borderCol, width: resolvedBorderWidth) : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed,
          customBorder: const CircleBorder(),
          splashColor: resolvedSplashColor,
          highlightColor: Colors.transparent,
          child: Center(child: innerIcon),
        ),
      ),
    );

    if (widget.tooltip != null) {
      buttonContent = Tooltip(message: widget.tooltip!, child: buttonContent);
    }

    return Semantics(
      button: true,
      enabled: _isEnabled,
      child: FocusableActionDetector(
        onShowHoverHighlight: (hover) {
          if (widget.animate) {
            setState(() {
              _isHovered = hover;
            });
          }
        },
        child: GestureDetector(
          onTapDown: (_) {
            if (widget.animate && _isEnabled) {
              setState(() {
                _isPressed = true;
              });
            }
          },
          onTapUp: (_) {
            if (widget.animate && _isEnabled) {
              setState(() {
                _isPressed = false;
              });
            }
          },
          onTapCancel: () {
            if (widget.animate && _isEnabled) {
              setState(() {
                _isPressed = false;
              });
            }
          },
          child: buttonContent,
        ),
      ),
    );
  }

  // ===========================================================================
  // STYLING RESOLVERS
  // ===========================================================================

  double _getDefaultDiameter() {
    switch (widget.size) {
      case TcButtonSize.small:
        return 30.0;
      case TcButtonSize.medium:
        return 38.0;
      case TcButtonSize.large:
        return 44.0;
      case TcButtonSize.xLarge:
        return 50.0;
    }
  }

  double _getDefaultIconSize() {
    switch (widget.size) {
      case TcButtonSize.small:
        return 16.0;
      case TcButtonSize.medium:
        return 20.0;
      case TcButtonSize.large:
        return 24.0;
      case TcButtonSize.xLarge:
        return 28.0;
    }
  }

  Color _getBgColor(BuildContext context) {
    if (widget.variant == TcButtonVariant.text ||
        widget.variant == TcButtonVariant.outlined) {
      return Colors.transparent;
    }

    final resolvedColor = TcColors.resolve(context, widget.color);

    if (widget.variant == TcButtonVariant.soft) {
      if (resolvedColor == TcColors.primaryMain || resolvedColor == Theme.of(context).colorScheme.primary) {
        return TcColors.primaryLighter;
      } else if (resolvedColor == TcColors.secondaryMain) {
        return TcColors.secondaryLighter;
      } else if (resolvedColor == TcColors.infoMain) {
        return TcColors.infoLighter;
      } else if (resolvedColor == TcColors.successMain) {
        return TcColors.successLighter;
      } else if (resolvedColor == TcColors.warningMain) {
        return TcColors.warningLighter;
      } else if (resolvedColor == TcColors.errorMain) {
        return TcColors.errorLighter;
      } else if (resolvedColor == TcColors.white) {
        return TcColors.white.withValues(alpha: 0.15);
      }
      return resolvedColor.withValues(alpha: 0.12);
    }

    // Contained style background
    return resolvedColor;
  }

  Color _getContentColor(BuildContext context) {
    if (!_isEnabled) {
      return TcColors.grey500;
    }

    final resolvedColor = TcColors.resolve(context, widget.color);

    if (widget.variant == TcButtonVariant.contained) {
      if (resolvedColor == TcColors.warningMain) {
        return TcColors.warningDarker;
      }
      if (resolvedColor == TcColors.white) {
        return TcColors.grey800;
      }
      return resolvedColor.computeLuminance() > 0.5 ? TcColors.grey800 : TcColors.white;
    }

    if (widget.variant == TcButtonVariant.soft) {
      if (resolvedColor == TcColors.primaryMain || resolvedColor == Theme.of(context).colorScheme.primary) {
        return TcColors.primaryDark;
      } else if (resolvedColor == TcColors.secondaryMain) {
        return TcColors.secondaryDark;
      } else if (resolvedColor == TcColors.infoMain) {
        return TcColors.infoDark;
      } else if (resolvedColor == TcColors.successMain) {
        return TcColors.successDark;
      } else if (resolvedColor == TcColors.warningMain) {
        return TcColors.warningDarker;
      } else if (resolvedColor == TcColors.errorMain) {
        return TcColors.errorDark;
      } else if (resolvedColor == TcColors.white) {
        return TcColors.white;
      }
      return resolvedColor;
    }

    // Outlined / Text style text colors
    if (resolvedColor == TcColors.grey800 || resolvedColor == TcColors.grey700) {
      return Theme.of(context).brightness == Brightness.dark ? TcColors.white : TcColors.grey800;
    }
    return resolvedColor;
  }

  Color? _getBorderColor(Color contentColor) {
    if (widget.variant != TcButtonVariant.outlined) {
      return null;
    }
    if (!_isEnabled) {
      return TcColors.grey300;
    }
    if (widget.color == TcColors.grey800) {
      return TcColors.grey300;
    }
    return contentColor.withValues(alpha: 0.48);
  }

  Color _getDisabledBgColor() {
    if (widget.variant == TcButtonVariant.text ||
        widget.variant == TcButtonVariant.outlined) {
      return Colors.transparent;
    }
    return TcColors.grey200;
  }
}
