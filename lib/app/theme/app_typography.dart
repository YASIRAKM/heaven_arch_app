import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

/// Font families declared in `pubspec.yaml`.
abstract final class AppFonts {
  static const body = 'DM Sans';
  static const heading = 'Manrope';

  /// DM Sans has proportional digits and no `tnum` feature, so it cannot set
  /// aligned amounts. Inter can.
  static const amount = 'Inter';
}

abstract final class AppTypography {
  static const _tabular = [FontFeature.tabularFigures()];

  /// Rupee amounts in tables, lists and forms.
  static const amount = TextStyle(
    fontFamily: AppFonts.amount,
    fontWeight: FontWeight.w600,
    fontFeatures: _tabular,
  );

  static TextStyle pageTitle(ScreenSize size) {
    final fontSize = switch (size) {
      ScreenSize.compact => 24.0,
      ScreenSize.medium => 26.0,
      ScreenSize.expanded => 28.0,
    };
    return _heading(fontSize, FontWeight.w700, -0.045, height: 1.2);
  }

  static TextStyle metricValue(ScreenSize size) {
    final fontSize = switch (size) {
      ScreenSize.compact => 18.0,
      ScreenSize.medium => 20.0,
      ScreenSize.expanded => 22.0,
    };
    return _heading(
      fontSize,
      FontWeight.w700,
      -0.035,
      height: 1.1,
    ).copyWith(fontFeatures: _tabular);
  }

  static TextTheme apply(TextTheme base) => base.copyWith(
    headlineMedium: _heading(24, FontWeight.w700, -0.045, height: 1.2),
    headlineSmall: _heading(20, FontWeight.w700, -0.035, height: 1.25),
    titleLarge: _heading(18, FontWeight.w700, -0.03, height: 1.3),
    titleMedium: _heading(15, FontWeight.w700, -0.02, height: 1.35),
    titleSmall: _body(13, FontWeight.w600, 1.4),
    bodyLarge: _body(14, FontWeight.w400, 1.5),
    bodyMedium: _body(13, FontWeight.w400, 1.55),
    bodySmall: _body(12, FontWeight.w400, 1.5),
    labelLarge: _body(12, FontWeight.w600, 1.3),
    labelMedium: _body(11, FontWeight.w600, 1.3),
    labelSmall: _body(11, FontWeight.w500, 1.35),
  );

  static TextStyle _heading(
    double fontSize,
    FontWeight weight,
    double trackingEm, {
    required double height,
  }) => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: fontSize,
    fontWeight: weight,
    // CSS letter-spacing is in em; Flutter's is in logical pixels.
    letterSpacing: trackingEm * fontSize,
    height: height,
  );

  static TextStyle _body(double fontSize, FontWeight weight, double height) =>
      TextStyle(
        fontFamily: AppFonts.body,
        fontSize: fontSize,
        fontWeight: weight,
        letterSpacing: 0,
        height: height,
      );
}
