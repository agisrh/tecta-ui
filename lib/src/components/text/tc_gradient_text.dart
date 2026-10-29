import 'package:flutter/material.dart';

/// A premium widget that displays text filled with a gradient effect.
///
/// Features:
/// - Supports customizable [Gradient].
/// - Fallback to a linear gradient using custom [colors] list.
/// - Defaults to a beautiful blue-to-cyan premium gradient matching Tecta style.
class TcGradientText extends StatelessWidget {
  /// The text to display.
  final String text;

  /// The gradient to apply to the text.
  /// If provided, this takes precedence over [colors].
  final Gradient? gradient;

  /// The colors to use for the default linear gradient.
  /// Defaults to a premium blue-to-cyan gradient.
  final List<Color>? colors;

  /// The text style to apply.
  final TextStyle? style;

  /// How the text should be aligned horizontally.
  final TextAlign? textAlign;

  /// The maximum number of lines for the text to span.
  final int? maxLines;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// Creates a [TcGradientText] widget.
  const TcGradientText(
    this.text, {
    super.key,
    this.gradient,
    this.colors,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final defaultGradient = LinearGradient(
      colors: colors ?? const [
        Color(0xFF0072DA), // Blue
        Color(0xFF00C6FF), // Cyan
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => (gradient ?? defaultGradient).createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}
