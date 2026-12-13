import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/app/theme/app_colors.dart';
import 'package:heavens_architecture/app/theme/app_theme.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('ColorScheme matches tokens.css', () {
    test('light', () {
      final scheme = AppTheme.light().colorScheme;
      expect(scheme.brightness, Brightness.light);
      expect(scheme.primary, const Color(0xFF16796F));
      expect(scheme.onPrimary, const Color(0xFFFFFFFF));
      expect(scheme.primaryContainer, const Color(0xFFE8F4F2));
      expect(scheme.onPrimaryContainer, const Color(0xFF105D56));
      expect(scheme.secondaryContainer, const Color(0xFFE7F3F2));
      expect(scheme.onSecondaryContainer, const Color(0xFF105D56));
      expect(scheme.surface, const Color(0xFFFFFFFF));
      expect(scheme.surfaceContainerHigh, const Color(0xFFF1F4F7));
      expect(scheme.onSurface, const Color(0xFF172433));
      expect(scheme.onSurfaceVariant, const Color(0xFF5E6B78));
      expect(scheme.outlineVariant, const Color(0xFFE0E6EC));
      expect(scheme.outline, const Color(0xFFD1D9E1));
      expect(scheme.error, const Color(0xFFB33D43));
      expect(scheme.errorContainer, const Color(0xFFFAE8E8));
    });

    test('dark', () {
      final scheme = AppTheme.dark().colorScheme;
      expect(scheme.brightness, Brightness.dark);
      expect(scheme.primary, const Color(0xFF55B9AA));
      expect(scheme.onPrimary, const Color(0xFF10201E));
      expect(scheme.primaryContainer, const Color(0xFF203B38));
      expect(scheme.onPrimaryContainer, const Color(0xFFC5F3EB));
      expect(scheme.secondaryContainer, const Color(0xFF203E3B));
      expect(scheme.onSecondaryContainer, const Color(0xFFC5F3EB));
      expect(scheme.surface, const Color(0xFF18212B));
      expect(scheme.surfaceContainerHigh, const Color(0xFF202B36));
      expect(scheme.onSurface, const Color(0xFFF1F5F7));
      expect(scheme.onSurfaceVariant, const Color(0xFFB6C1CA));
      expect(scheme.outlineVariant, const Color(0xFF303D49));
      expect(scheme.outline, const Color(0xFF42515D));
      expect(scheme.error, const Color(0xFFF07D80));
      expect(scheme.onError, const Color(0xFF10201E));
      expect(scheme.errorContainer, const Color(0xFF3B2529));
    });

    test('canvas is the scaffold background in both themes', () {
      expect(
        AppTheme.light().scaffoldBackgroundColor,
        const Color(0xFFF5F7FA),
      );
      expect(AppTheme.dark().scaffoldBackgroundColor, const Color(0xFF10161D));
    });
  });

  group('AppTokens match tokens.css', () {
    test('light', () {
      final tokens = AppTheme.light().extension<AppTokens>()!;
      expect(tokens.canvas, const Color(0xFFF5F7FA));
      expect(tokens.surfaceSelected, const Color(0xFFE7F3F2));
      expect(tokens.textMuted, const Color(0xFF8995A1));
      expect(tokens.accentStrong, const Color(0xFF126B63));
      expect(tokens.success, const Color(0xFF24734B));
      expect(tokens.successSoft, const Color(0xFFE5F5EC));
      expect(tokens.warning, const Color(0xFF986300));
      expect(tokens.warningSoft, const Color(0xFFFFF4DC));
      expect(tokens.info, const Color(0xFF3F6F9C));
      expect(tokens.infoSoft, const Color(0xFFE8F1FA));
    });

    test('dark', () {
      final tokens = AppTheme.dark().extension<AppTokens>()!;
      expect(tokens.canvas, const Color(0xFF10161D));
      expect(tokens.surfaceSelected, const Color(0xFF203E3B));
      expect(tokens.textMuted, const Color(0xFF8997A3));
      expect(tokens.accentStrong, const Color(0xFF70CCBC));
      expect(tokens.success, const Color(0xFF78D39E));
      expect(tokens.successSoft, const Color(0xFF1D382B));
      expect(tokens.warning, const Color(0xFFE7B75C));
      expect(tokens.warningSoft, const Color(0xFF3C311E));
      expect(tokens.info, const Color(0xFF87B9E9));
      expect(tokens.infoSoft, const Color(0xFF1E3041));
    });

    test('copyWith replaces only the given field', () {
      final tokens = AppTokens.from(AppColors.light);
      final changed = tokens.copyWith(success: const Color(0xFF000000));
      expect(changed.success, const Color(0xFF000000));
      expect(changed.warning, tokens.warning);
    });

    test('lerp reaches each end and tolerates null', () {
      final light = AppTokens.from(AppColors.light);
      final dark = AppTokens.from(AppColors.dark);
      expect(light.lerp(dark, 0).canvas, light.canvas);
      expect(light.lerp(dark, 1).canvas, dark.canvas);
      expect(light.lerp(null, 0.5), light);
    });
  });

  group('contrast meets AA at 4.5:1', () {
    for (final (name, colors) in [
      ('light', AppColors.light),
      ('dark', AppColors.dark),
    ]) {
      <String, (Color, Color)>{
        'onAccent on accent': (colors.onAccent, colors.accent),
        'onDanger on danger': (colors.onDanger, colors.danger),
        'primary text on surface': (colors.textPrimary, colors.surface),
        'primary text on canvas': (colors.textPrimary, colors.canvas),
        'secondary text on surface': (colors.textSecondary, colors.surface),
        'secondary text on raised': (
          colors.textSecondary,
          colors.surfaceRaised,
        ),
        'success on soft': (colors.success, colors.successSoft),
        'warning on soft': (colors.warning, colors.warningSoft),
        'danger on soft': (colors.danger, colors.dangerSoft),
        'info on soft': (colors.info, colors.infoSoft),
        'accent ink on accent soft': (colors.accentInk, colors.accentSoft),
        'accent ink on selected surface': (
          colors.accentInk,
          colors.surfaceSelected,
        ),
      }.forEach((label, pair) {
        test('$name: $label', () {
          expect(contrast(pair.$1, pair.$2), greaterThanOrEqualTo(4.5));
        });
      });
    }
  });

  group('typography', () {
    test('body is DM Sans and titles are Manrope', () {
      final text = AppTheme.light().textTheme;
      expect(text.bodyMedium?.fontFamily, AppFonts.body);
      expect(text.labelLarge?.fontFamily, AppFonts.body);
      expect(text.headlineMedium?.fontFamily, AppFonts.heading);
      expect(text.titleLarge?.fontFamily, AppFonts.heading);
    });

    test('no text style goes below 11', () {
      final text = AppTheme.light().textTheme;
      for (final style in [
        text.labelSmall,
        text.labelMedium,
        text.labelLarge,
        text.bodySmall,
      ]) {
        expect(style?.fontSize, greaterThanOrEqualTo(11));
      }
    });

    test('amounts use Inter with tabular figures', () {
      expect(AppTypography.amount.fontFamily, 'Inter');
      expect(
        AppTypography.amount.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
    });

    test('metric values use Manrope with tabular figures', () {
      final style = AppTypography.metricValue(ScreenSize.expanded);
      expect(style.fontFamily, AppFonts.heading);
      expect(
        style.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
    });

    test('page title grows with the screen class', () {
      double size(ScreenSize s) => AppTypography.pageTitle(s).fontSize!;
      expect(size(ScreenSize.compact), lessThan(size(ScreenSize.expanded)));
    });
  });

  test('density is standard so desktop keeps full-height controls', () {
    expect(AppTheme.light().visualDensity, VisualDensity.standard);
  });

  test('dialogs use surface rather than the raised token', () {
    final theme = AppTheme.light();
    expect(theme.dialogTheme.backgroundColor, theme.colorScheme.surface);
  });
}
