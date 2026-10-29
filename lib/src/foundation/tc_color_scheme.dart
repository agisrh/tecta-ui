import 'package:flutter/material.dart';
import 'package:tecta_ui/src/foundation/tc_colors.dart';

/// Extension tema khusus untuk Tc Design System.
/// Memungkinkan interoperabilitas penuh dengan [Theme.of(context).extension<TcColorScheme>()].
class TcColorScheme extends ThemeExtension<TcColorScheme> {
  final Color primaryLighter;
  final Color primaryLight;
  final Color primaryMain;
  final Color primaryDark;
  final Color primaryDarker;

  final Color secondaryLighter;
  final Color secondaryLight;
  final Color secondaryMain;
  final Color secondaryDark;
  final Color secondaryDarker;

  final Color successLighter;
  final Color successLight;
  final Color successMain;
  final Color successDark;
  final Color successDarker;

  final Color warningLighter;
  final Color warningLight;
  final Color warningMain;
  final Color warningDark;
  final Color warningDarker;

  final Color errorLighter;
  final Color errorLight;
  final Color errorMain;
  final Color errorDark;
  final Color errorDarker;

  final Color infoLighter;
  final Color infoLight;
  final Color infoMain;
  final Color infoDark;
  final Color infoDarker;

  final Color grey50;
  final Color grey100;
  final Color grey200;
  final Color grey300;
  final Color grey400;
  final Color grey500;
  final Color grey600;
  final Color grey700;
  final Color grey800;
  final Color grey900;

  final Color white;
  final Color black;

  const TcColorScheme({
    required this.primaryLighter,
    required this.primaryLight,
    required this.primaryMain,
    required this.primaryDark,
    required this.primaryDarker,
    required this.secondaryLighter,
    required this.secondaryLight,
    required this.secondaryMain,
    required this.secondaryDark,
    required this.secondaryDarker,
    required this.successLighter,
    required this.successLight,
    required this.successMain,
    required this.successDark,
    required this.successDarker,
    required this.warningLighter,
    required this.warningLight,
    required this.warningMain,
    required this.warningDark,
    required this.warningDarker,
    required this.errorLighter,
    required this.errorLight,
    required this.errorMain,
    required this.errorDark,
    required this.errorDarker,
    required this.infoLighter,
    required this.infoLight,
    required this.infoMain,
    required this.infoDark,
    required this.infoDarker,
    required this.grey50,
    required this.grey100,
    required this.grey200,
    required this.grey300,
    required this.grey400,
    required this.grey500,
    required this.grey600,
    required this.grey700,
    required this.grey800,
    required this.grey900,
    required this.white,
    required this.black,
  });

  /// Factory untuk skema warna Terang (Light Mode).
  factory TcColorScheme.light({
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    return TcColorScheme(
      primaryLighter: TcColors.primaryLighter,
      primaryLight: TcColors.primaryLight,
      primaryMain: primaryColor ?? TcColors.primaryMain,
      primaryDark: TcColors.primaryDark,
      primaryDarker: TcColors.primaryDarker,
      secondaryLighter: TcColors.secondaryLighter,
      secondaryLight: TcColors.secondaryLight,
      secondaryMain: secondaryColor ?? TcColors.secondaryMain,
      secondaryDark: TcColors.secondaryDark,
      secondaryDarker: TcColors.secondaryDarker,
      successLighter: TcColors.successLighter,
      successLight: TcColors.successLight,
      successMain: TcColors.successMain,
      successDark: TcColors.successDark,
      successDarker: TcColors.successDarker,
      warningLighter: TcColors.warningLighter,
      warningLight: TcColors.warningLight,
      warningMain: TcColors.warningMain,
      warningDark: TcColors.warningDark,
      warningDarker: TcColors.warningDarker,
      errorLighter: TcColors.errorLighter,
      errorLight: TcColors.errorLight,
      errorMain: TcColors.errorMain,
      errorDark: TcColors.errorDark,
      errorDarker: TcColors.errorDarker,
      infoLighter: TcColors.infoLighter,
      infoLight: TcColors.infoLight,
      infoMain: TcColors.infoMain,
      infoDark: TcColors.infoDark,
      infoDarker: TcColors.infoDarker,
      grey50: TcColors.grey50,
      grey100: TcColors.grey100,
      grey200: TcColors.grey200,
      grey300: TcColors.grey300,
      grey400: TcColors.grey400,
      grey500: TcColors.grey500,
      grey600: TcColors.grey600,
      grey700: TcColors.grey700,
      grey800: TcColors.grey800,
      grey900: TcColors.grey900,
      white: TcColors.white,
      black: TcColors.black,
    );
  }

  /// Factory untuk skema warna Gelap (Dark Mode).
  factory TcColorScheme.dark({
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    return TcColorScheme(
      primaryLighter: TcColors.primaryLighter,
      primaryLight: TcColors.primaryLight,
      primaryMain: primaryColor ?? TcColors.primaryMain,
      primaryDark: TcColors.primaryDark,
      primaryDarker: TcColors.primaryDarker,
      secondaryLighter: TcColors.secondaryLighter,
      secondaryLight: TcColors.secondaryLight,
      secondaryMain: secondaryColor ?? TcColors.secondaryMain,
      secondaryDark: TcColors.secondaryDark,
      secondaryDarker: TcColors.secondaryDarker,
      successLighter: TcColors.successLighter,
      successLight: TcColors.successLight,
      successMain: TcColors.successLight, // resolved
      successDark: TcColors.successDark,
      successDarker: TcColors.successDarker,
      warningLighter: TcColors.warningLighter,
      warningLight: TcColors.warningLight,
      warningMain: TcColors.warningLight, // resolved
      warningDark: TcColors.warningDark,
      warningDarker: TcColors.warningDarker,
      errorLighter: TcColors.errorLighter,
      errorLight: TcColors.errorLight,
      errorMain: TcColors.errorMain,
      errorDark: TcColors.errorDark,
      errorDarker: TcColors.errorDarker,
      infoLighter: TcColors.infoLighter,
      infoLight: TcColors.infoLight,
      infoMain: TcColors.infoLight, // resolved
      infoDark: TcColors.infoDark,
      infoDarker: TcColors.infoDarker,
      grey50: TcColors.grey50,
      grey100: TcColors.grey100,
      grey200: TcColors.grey200,
      grey300: TcColors.grey300,
      grey400: TcColors.grey400,
      grey500: TcColors.grey500,
      grey600: TcColors.grey600,
      grey700: TcColors.grey700,
      grey800: TcColors.grey800,
      grey900: TcColors.grey900,
      white: TcColors.white,
      black: TcColors.black,
    );
  }

  @override
  TcColorScheme copyWith({
    Color? primaryLighter,
    Color? primaryLight,
    Color? primaryMain,
    Color? primaryDark,
    Color? primaryDarker,
    Color? secondaryLighter,
    Color? secondaryLight,
    Color? secondaryMain,
    Color? secondaryDark,
    Color? secondaryDarker,
    Color? successLighter,
    Color? successLight,
    Color? successMain,
    Color? successDark,
    Color? successDarker,
    Color? warningLighter,
    Color? warningLight,
    Color? warningMain,
    Color? warningDark,
    Color? warningDarker,
    Color? errorLighter,
    Color? errorLight,
    Color? errorMain,
    Color? errorDark,
    Color? errorDarker,
    Color? infoLighter,
    Color? infoLight,
    Color? infoMain,
    Color? infoDark,
    Color? infoDarker,
    Color? grey50,
    Color? grey100,
    Color? grey200,
    Color? grey300,
    Color? grey400,
    Color? grey500,
    Color? grey600,
    Color? grey700,
    Color? grey800,
    Color? grey900,
    Color? white,
    Color? black,
  }) {
    return TcColorScheme(
      primaryLighter: primaryLighter ?? this.primaryLighter,
      primaryLight: primaryLight ?? this.primaryLight,
      primaryMain: primaryMain ?? this.primaryMain,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryDarker: primaryDarker ?? this.primaryDarker,
      secondaryLighter: secondaryLighter ?? this.secondaryLighter,
      secondaryLight: secondaryLight ?? this.secondaryLight,
      secondaryMain: secondaryMain ?? this.secondaryMain,
      secondaryDark: secondaryDark ?? this.secondaryDark,
      secondaryDarker: secondaryDarker ?? this.secondaryDarker,
      successLighter: successLighter ?? this.successLighter,
      successLight: successLight ?? this.successLight,
      successMain: successMain ?? this.successMain,
      successDark: successDark ?? this.successDark,
      successDarker: successDarker ?? this.successDarker,
      warningLighter: warningLighter ?? this.warningLighter,
      warningLight: warningLight ?? this.warningLight,
      warningMain: warningMain ?? this.warningMain,
      warningDark: warningDark ?? this.warningDark,
      warningDarker: warningDarker ?? this.warningDarker,
      errorLighter: errorLighter ?? this.errorLighter,
      errorLight: errorLight ?? this.errorLight,
      errorMain: errorMain ?? this.errorMain,
      errorDark: errorDark ?? this.errorDark,
      errorDarker: errorDarker ?? this.errorDarker,
      infoLighter: infoLighter ?? this.infoLighter,
      infoLight: infoLight ?? this.infoLight,
      infoMain: infoMain ?? this.infoMain,
      infoDark: infoDark ?? this.infoDark,
      infoDarker: infoDarker ?? this.infoDarker,
      grey50: grey50 ?? this.grey50,
      grey100: grey100 ?? this.grey100,
      grey200: grey200 ?? this.grey200,
      grey300: grey300 ?? this.grey300,
      grey400: grey400 ?? this.grey400,
      grey500: grey500 ?? this.grey500,
      grey600: grey600 ?? this.grey600,
      grey700: grey700 ?? this.grey700,
      grey800: grey800 ?? this.grey800,
      grey900: grey900 ?? this.grey900,
      white: white ?? this.white,
      black: black ?? this.black,
    );
  }

  @override
  TcColorScheme lerp(ThemeExtension<TcColorScheme>? other, double t) {
    if (other is! TcColorScheme) {
      return this;
    }
    return TcColorScheme(
      primaryLighter: Color.lerp(primaryLighter, other.primaryLighter, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primaryMain: Color.lerp(primaryMain, other.primaryMain, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryDarker: Color.lerp(primaryDarker, other.primaryDarker, t)!,
      secondaryLighter: Color.lerp(secondaryLighter, other.secondaryLighter, t)!,
      secondaryLight: Color.lerp(secondaryLight, other.secondaryLight, t)!,
      secondaryMain: Color.lerp(secondaryMain, other.secondaryMain, t)!,
      secondaryDark: Color.lerp(secondaryDark, other.secondaryDark, t)!,
      secondaryDarker: Color.lerp(secondaryDarker, other.secondaryDarker, t)!,
      successLighter: Color.lerp(successLighter, other.successLighter, t)!,
      successLight: Color.lerp(successLight, other.successLight, t)!,
      successMain: Color.lerp(successMain, other.successMain, t)!,
      successDark: Color.lerp(successDark, other.successDark, t)!,
      successDarker: Color.lerp(successDarker, other.successDarker, t)!,
      warningLighter: Color.lerp(warningLighter, other.warningLighter, t)!,
      warningLight: Color.lerp(warningLight, other.warningLight, t)!,
      warningMain: Color.lerp(warningMain, other.warningMain, t)!,
      warningDark: Color.lerp(warningDark, other.warningDark, t)!,
      warningDarker: Color.lerp(warningDarker, other.warningDarker, t)!,
      errorLighter: Color.lerp(errorLighter, other.errorLighter, t)!,
      errorLight: Color.lerp(errorLight, other.errorLight, t)!,
      errorMain: Color.lerp(errorMain, other.errorMain, t)!,
      errorDark: Color.lerp(errorDark, other.errorDark, t)!,
      errorDarker: Color.lerp(errorDarker, other.errorDarker, t)!,
      infoLighter: Color.lerp(infoLighter, other.infoLighter, t)!,
      infoLight: Color.lerp(infoLight, other.infoLight, t)!,
      infoMain: Color.lerp(infoMain, other.infoMain, t)!,
      infoDark: Color.lerp(infoDark, other.infoDark, t)!,
      infoDarker: Color.lerp(infoDarker, other.infoDarker, t)!,
      grey50: Color.lerp(grey50, other.grey50, t)!,
      grey100: Color.lerp(grey100, other.grey100, t)!,
      grey200: Color.lerp(grey200, other.grey200, t)!,
      grey300: Color.lerp(grey300, other.grey300, t)!,
      grey400: Color.lerp(grey400, other.grey400, t)!,
      grey500: Color.lerp(grey500, other.grey500, t)!,
      grey600: Color.lerp(grey600, other.grey600, t)!,
      grey700: Color.lerp(grey700, other.grey700, t)!,
      grey800: Color.lerp(grey800, other.grey800, t)!,
      grey900: Color.lerp(grey900, other.grey900, t)!,
      white: Color.lerp(white, other.white, t)!,
      black: Color.lerp(black, other.black, t)!,
    );
  }
}
