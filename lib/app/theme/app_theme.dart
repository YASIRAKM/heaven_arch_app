import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_colors.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);

  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    final scheme = _scheme(colors, brightness);
    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: AppFonts.body,
      scaffoldBackgroundColor: colors.canvas,
    );
    final text = AppTypography.apply(base.textTheme).apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppLayout.radiusControl),
    );
    final buttonStyle = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(64, AppLayout.controlHeight),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 14),
      ),
      shape: WidgetStatePropertyAll(buttonShape),
      textStyle: WidgetStatePropertyAll(text.labelLarge),
    );
    return base.copyWith(
      textTheme: text,
      // Adaptive density shrinks controls on desktop and desktop web to 30.
      visualDensity: VisualDensity.standard,
      extensions: [AppTokens.from(colors)],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        surfaceTintColor: Colors.transparent,
      ),
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: buttonStyle.copyWith(
          foregroundColor: WidgetStatePropertyAll(colors.textPrimary),
          side: WidgetStatePropertyAll(BorderSide(color: colors.border)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: buttonStyle.copyWith(
          foregroundColor: WidgetStatePropertyAll(colors.accentInk),
        ),
      ),
      inputDecorationTheme: _inputs(colors, text),
      cardTheme: CardThemeData(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppLayout.radiusCard),
          side: BorderSide(color: colors.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        // Material would otherwise use surfaceContainerHigh, the raised token.
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppLayout.radiusDialog),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.surfaceSelected,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colors.accentInk : colors.textSecondary,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return text.labelMedium?.copyWith(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? colors.accentInk : colors.textSecondary,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.surface,
        indicatorColor: colors.surfaceSelected,
        selectedIconTheme: IconThemeData(color: colors.accentInk),
        unselectedIconTheme: IconThemeData(color: colors.textSecondary),
        selectedLabelTextStyle: text.labelLarge?.copyWith(
          color: colors.accentInk,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: text.labelLarge?.copyWith(
          color: colors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.textPrimary,
        contentTextStyle: text.bodyMedium?.copyWith(color: colors.surface),
      ),
    );
  }

  static ColorScheme _scheme(AppColors colors, Brightness brightness) =>
      ColorScheme(
        brightness: brightness,
        primary: colors.accent,
        onPrimary: colors.onAccent,
        primaryContainer: colors.accentSoft,
        onPrimaryContainer: colors.accentInk,
        secondary: colors.accent,
        onSecondary: colors.onAccent,
        secondaryContainer: colors.surfaceSelected,
        onSecondaryContainer: colors.accentInk,
        error: colors.danger,
        onError: colors.onDanger,
        errorContainer: colors.dangerSoft,
        onErrorContainer: colors.danger,
        surface: colors.surface,
        onSurface: colors.textPrimary,
        onSurfaceVariant: colors.textSecondary,
        surfaceContainerHigh: colors.surfaceRaised,
        outline: colors.borderStrong,
        outlineVariant: colors.border,
      );

  static InputDecorationThemeData _inputs(AppColors colors, TextTheme text) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppLayout.radiusControl),
          borderSide: BorderSide(color: color, width: width),
        );
    return InputDecorationThemeData(
      isDense: true,
      filled: true,
      fillColor: colors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      hintStyle: text.bodyMedium?.copyWith(color: colors.textSecondary),
      // One line would cut off server errors at 320 wide and 2.0 text scale.
      errorMaxLines: 3,
      helperMaxLines: 3,
      border: border(colors.borderStrong),
      enabledBorder: border(colors.borderStrong),
      focusedBorder: border(colors.accent, 2),
      errorBorder: border(colors.danger),
      focusedErrorBorder: border(colors.danger, 2),
    );
  }
}
