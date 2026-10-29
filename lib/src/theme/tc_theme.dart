import 'package:flutter/material.dart';
import 'package:tecta_ui/src/foundation/tc_colors.dart';
import 'package:tecta_ui/src/foundation/tc_color_scheme.dart';
import 'package:tecta_ui/src/foundation/tc_typography.dart';

/// Defines the global Light and Dark ThemeData for the Tc Design System.
/// Adapts core colors, Google Sans typography, and custom widget themes.
class TcTheme {
  TcTheme._();

  /// Returns the configured Light ThemeData
  static ThemeData get lightTheme => buildTheme(brightness: Brightness.light);

  /// Returns the configured Dark ThemeData
  static ThemeData get darkTheme => buildTheme(brightness: Brightness.dark);

  /// Builds a customized ThemeData with dynamic colors
  static ThemeData buildTheme({
    required Brightness brightness,
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    final isDark = brightness == Brightness.dark;
    final primary = primaryColor ?? TcColors.primaryMain;
    final secondary = secondaryColor ?? TcColors.secondaryMain;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'packages/tecta_ui/Google Sans',
      scaffoldBackgroundColor: isDark ? TcColors.grey900 : TcColors.grey100,
      cardColor: isDark ? TcColors.grey800 : TcColors.white,
      dividerColor: (isDark ? TcColors.grey700 : TcColors.grey300).withValues(alpha: 0.5),
      colorScheme: isDark
          ? ColorScheme.dark(
              primary: primary,
              secondary: secondary,
              surface: TcColors.grey800,
              error: TcColors.errorMain,
            )
          : ColorScheme.light(
              primary: primary,
              secondary: secondary,
              surface: TcColors.white,
              error: TcColors.errorMain,
            ),
      extensions: [
        isDark
            ? TcColorScheme.dark(
                primaryColor: primary,
                secondaryColor: secondary,
              )
            : TcColorScheme.light(
                primaryColor: primary,
                secondaryColor: secondary,
              ),
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? TcColors.grey900 : TcColors.white,
        foregroundColor: isDark ? TcColors.white : TcColors.grey800,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      textTheme: TextTheme(
        displayMedium: isDark
            ? TcTypography.h1.copyWith(color: TcColors.white)
            : TcTypography.h1,
        headlineLarge: isDark
            ? TcTypography.h2.copyWith(color: TcColors.white)
            : TcTypography.h2,
        headlineMedium: isDark
            ? TcTypography.h3.copyWith(color: TcColors.white)
            : TcTypography.h3,
        titleLarge: isDark
            ? TcTypography.h4.copyWith(color: TcColors.white)
            : TcTypography.h4,
        titleMedium: isDark
            ? TcTypography.h5.copyWith(color: TcColors.white)
            : TcTypography.h5,
        titleSmall: isDark
            ? TcTypography.h6.copyWith(color: TcColors.white)
            : TcTypography.h6,
        labelLarge: isDark
            ? TcTypography.subtitle1.copyWith(color: TcColors.white)
            : TcTypography.subtitle1,
        labelMedium: isDark
            ? TcTypography.subtitle2.copyWith(color: TcColors.white)
            : TcTypography.subtitle2,
        bodyLarge: isDark
            ? TcTypography.body1.copyWith(color: TcColors.white)
            : TcTypography.body1,
        bodyMedium: isDark
            ? TcTypography.body2.copyWith(color: TcColors.grey400)
            : TcTypography.body2,
        bodySmall: isDark
            ? TcTypography.caption.copyWith(color: TcColors.grey500)
            : TcTypography.caption,
        labelSmall: isDark
            ? TcTypography.overline.copyWith(color: TcColors.grey400)
            : TcTypography.overline,
      ),
    );
  }
}
