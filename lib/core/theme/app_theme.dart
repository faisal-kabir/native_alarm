import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../gen/fonts.gen.dart';
import 'app_color.dart';
import 'dimension.dart';

/// App-wide theme. The design is dark only (iOS dark tokens). Text uses the system
/// font (SF Pro on iOS, Roboto on Android), so no fontFamily is set.
///
/// Every text style sets letterSpacing, otherwise Material 3's default tracking
/// (e.g. 0.4 on bodySmall) is merged in and the text looks wider than designed.
///
/// Text roles used by the screens:
/// * headlineLarge  – large screen title ("My Alarms")
/// * headlineSmall  – section header ("Your alarms")
/// * titleLarge     – card title ("Set your first alarm")
/// * titleMedium    – list row title (a reason's name)
/// * titleSmall     – quiet add-row label ("New Reason")
/// * bodyLarge      – list row subtitle ("Health · Encouraging")
/// * bodyMedium     – regular body text
/// * bodySmall      – supporting, muted text under a title
/// * labelLarge     – small secondary label ("Up to 3")
/// * labelSmall     – tab bar label
abstract final class AppTheme {
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColor.primary,
      onPrimary: AppColor.onPrimary,
      secondary: AppColor.primary,
      onSecondary: AppColor.onPrimary,
      surface: AppColor.cardColor,
      onSurface: AppColor.textColor,
    ),
    primaryColor: AppColor.primary,
    primaryColorDark: AppColor.textColor,
    primaryColorLight: AppColor.textColor,
    scaffoldBackgroundColor: AppColor.backgroundColor,
    dividerColor: AppColor.transparent,
    canvasColor: AppColor.cardColor,
    splashFactory: NoSplash.splashFactory,
    // Android gets the iOS slide too (iOS already uses it by default): a new page slides
    // in from the right and goes back out to the right, for every route.
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder()},
    ),
    hoverColor: AppColor.transparent,
    splashColor: AppColor.transparent,
    highlightColor: AppColor.transparent,
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: AppColor.slotFree,
      cursorColor: AppColor.primary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: AppColor.textMuted,
        fontSize: 14.spMin,
        fontWeight: Dimension.textRegular,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.backgroundColor,
      iconTheme: const IconThemeData(color: AppColor.iconColor),
      titleTextStyle: TextStyle(
        color: AppColor.textColor,
        fontSize: 20.spMin,
        fontWeight: Dimension.textMedium,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColor.cardColor,
    ),
    cardTheme: CardThemeData(
      color: AppColor.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      elevation: 0,
      clipBehavior: Clip.antiAlias,
    ),
    buttonTheme: const ButtonThemeData(buttonColor: AppColor.primary),
    iconTheme: const IconThemeData(color: AppColor.iconColor),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: AppColor.titleColor,
        fontSize: 34.spMin,
        height: 40.8 / 34,
        fontWeight: Dimension.textBold,
        letterSpacing: 0.3,
        decorationColor: AppColor.titleColor,
      ),
      headlineMedium: TextStyle(
        color: AppColor.textColor,
        fontSize: 24.spMin,
        fontWeight: Dimension.textBold,
        letterSpacing: 0,
        decorationColor: AppColor.textColor,
      ),
      headlineSmall: TextStyle(
        color: AppColor.textColor,
        fontSize: 20.spMin,
        fontWeight: Dimension.textBold,
        letterSpacing: -0.3,
        decorationColor: AppColor.textColor,
      ),
      displaySmall: TextStyle(
        color: AppColor.textColor,
        fontSize: 14.spMin,
        fontWeight: Dimension.textRegular,
        letterSpacing: 0,
        decorationColor: AppColor.textColor,
      ),
      titleLarge: TextStyle(
        color: AppColor.textColor,
        fontSize: 21.spMin,
        height: 25.2 / 21,
        fontWeight: Dimension.textRegular,
        letterSpacing: -0.3,
        decorationColor: AppColor.textColor,
      ),
      titleMedium: TextStyle(
        color: AppColor.titleColor,
        fontSize: 17.spMin,
        height: 20 / 17,
        fontWeight: Dimension.textSemiBold,
        letterSpacing: -0.4,
        decorationColor: AppColor.titleColor,
      ),
      titleSmall: TextStyle(
        color: AppColor.textColor,
        fontSize: 16.5.spMin,
        fontWeight: Dimension.textSemiBold,
        letterSpacing: -0.2,
        decorationColor: AppColor.textColor,
      ),
      bodyLarge: TextStyle(
        color: AppColor.textSecondary,
        fontSize: 15.spMin,
        height: 17.5 / 15,
        fontWeight: Dimension.textRegular,
        letterSpacing: -0.2,
        decorationColor: AppColor.textSecondary,
      ),
      bodyMedium: TextStyle(
        color: AppColor.textColor,
        fontSize: 14.spMin,
        fontWeight: Dimension.textRegular,
        letterSpacing: 0,
        decorationColor: AppColor.textColor,
      ),
      bodySmall: TextStyle(
        color: AppColor.textMuted,
        fontSize: 14.spMin,
        height: 16.5 / 14,
        fontWeight: Dimension.textRegular,
        letterSpacing: 0,
        decorationColor: AppColor.textMuted,
      ),
      labelLarge: TextStyle(
        color: AppColor.textSecondary,
        fontSize: 14.spMin,
        fontWeight: Dimension.textSemiBold,
        letterSpacing: 0,
        decorationColor: AppColor.textSecondary,
      ),
      labelSmall: TextStyle(
        color: AppColor.tabIdle,
        fontSize: 10.5.spMin,
        height: 12 / 10.5,
        fontWeight: Dimension.textSemiBold,
        letterSpacing: 0.05,
        decorationColor: AppColor.tabIdle,
      ),
    ),
  );
}

/// The onboarding's typeface: Inter, one variable font. Its shell sets Inter on every
/// text role, so shared widgets inside it use Inter too; a screen takes a role from
/// `appTheme(context).textTheme`, `copyWith`s its size and weight, then adds `.inter`
/// for the optical-size axis (display shapes on big titles). The weight axis follows
/// `fontWeight` by itself.
extension InterText on TextStyle {
  TextStyle get inter => copyWith(
    fontFamily: FontFamily.inter,
    leadingDistribution: TextLeadingDistribution.even,
    fontVariations: [
      FontVariation.opticalSize((fontSize ?? 14).clamp(14, 32).toDouble()),
    ],
  );

  /// A tab's large title ("My Alarms"): Inter 32 / 500.
  TextStyle get screenTitle => copyWith(
    fontSize: 32.spMin,
    fontWeight: Dimension.textMedium,
    letterSpacing: -0.8,
    height: 1.16,
    color: AppColor.white,
  ).inter;

  /// A section's or a sheet's heading ("Next alarm"): Inter 20 / 600.
  TextStyle get sectionTitle => copyWith(
    fontSize: 20.spMin,
    fontWeight: Dimension.textSemiBold,
    letterSpacing: -0.4,
    height: 24.5 / 20,
    color: AppColor.white,
  ).inter;

  /// Every role of a text theme in Inter (the onboarding's shell).
  static TextTheme theme(TextTheme base) =>
      base.apply(fontFamily: FontFamily.inter);
}

/// Apple's SF tracking by point size (the system font's own letter spacing).
const Map<int, double> _appleTracking = {
  6: 0.24, 7: 0.23, 8: 0.21, 9: 0.17, 10: 0.12, 11: 0.06, 12: 0, //
  13: -0.08, 14: -0.15, 15: -0.234, 16: -0.31, 17: -0.43, 18: -0.44,
  19: -0.45, 20: -0.45, 21: -0.36, 22: -0.26, 23: -0.1, 24: 0.07,
  25: 0.15, 26: 0.22, 27: 0.29, 28: 0.38, 29: 0.4, 30: 0.4, 31: 0.39,
  32: 0.41, 33: 0.4, 34: 0.4, 35: 0.38, 36: 0.37, 37: 0.36, 38: 0.37,
  39: 0.38, 40: 0.37, 41: 0.36, 42: 0.37, 43: 0.38, 44: 0.37, 45: 0.35,
  46: 0.36, 47: 0.37, 48: 0.35, 49: 0.33, 50: 0.34, 51: 0.35, 52: 0.33,
  53: 0.31, 54: 0.32, 56: 0.3, 58: 0.28, 60: 0.26, 62: 0.24, 64: 0.22,
  66: 0.19, 68: 0.17, 70: 0.14, 72: 0.14, 76: 0.07, 80: 0,
};

/// iOS's own system text, for the onboarding's demo of the phone's lock screen and
/// alarm: SF Text below 20 pt and SF Display from 20, with Apple's tracking for the
/// size added to the style's own letter spacing.
extension SystemText on TextStyle {
  TextStyle get system {
    final size = fontSize ?? 14;
    return copyWith(
      fontFamily: size >= 20 ? 'CupertinoSystemDisplay' : 'CupertinoSystemText',
      letterSpacing: _tracking(size) + (letterSpacing ?? 0),
      leadingDistribution: TextLeadingDistribution.even,
    );
  }

  static double _tracking(double size) {
    if (size >= 80) return 0;
    if (size <= 6) return _appleTracking[6]!;
    final keys = _appleTracking.keys.toList();
    for (var i = 1; i < keys.length; i++) {
      final hi = keys[i];
      if (size <= hi) {
        final lo = keys[i - 1];
        final t = (size - lo) / (hi - lo);
        return _appleTracking[lo]! +
            (_appleTracking[hi]! - _appleTracking[lo]!) * t;
      }
    }
    return 0;
  }
}
