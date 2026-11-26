import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_colors.dart';

/// Semantic tokens that have no slot in [ColorScheme].
///
/// [textMuted] fails AA on light surfaces, so use it only for decoration.
/// Text that carries meaning uses `onSurfaceVariant`.
@immutable
final class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.canvas,
    required this.surfaceSelected,
    required this.textMuted,
    required this.accentStrong,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.info,
    required this.infoSoft,
    required this.focusRing,
    required this.shadowSm,
    required this.shadowMd,
  });

  factory AppTokens.from(AppColors colors) => AppTokens(
    canvas: colors.canvas,
    surfaceSelected: colors.surfaceSelected,
    textMuted: colors.textMuted,
    accentStrong: colors.accentStrong,
    success: colors.success,
    successSoft: colors.successSoft,
    warning: colors.warning,
    warningSoft: colors.warningSoft,
    info: colors.info,
    infoSoft: colors.infoSoft,
    focusRing: colors.focusRing,
    shadowSm: colors.shadowSm,
    shadowMd: colors.shadowMd,
  );

  final Color canvas;
  final Color surfaceSelected;
  final Color textMuted;
  final Color accentStrong;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color info;
  final Color infoSoft;
  final Color focusRing;
  final List<BoxShadow> shadowSm;
  final List<BoxShadow> shadowMd;

  @override
  AppTokens copyWith({
    Color? canvas,
    Color? surfaceSelected,
    Color? textMuted,
    Color? accentStrong,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? info,
    Color? infoSoft,
    Color? focusRing,
    List<BoxShadow>? shadowSm,
    List<BoxShadow>? shadowMd,
  }) => AppTokens(
    canvas: canvas ?? this.canvas,
    surfaceSelected: surfaceSelected ?? this.surfaceSelected,
    textMuted: textMuted ?? this.textMuted,
    accentStrong: accentStrong ?? this.accentStrong,
    success: success ?? this.success,
    successSoft: successSoft ?? this.successSoft,
    warning: warning ?? this.warning,
    warningSoft: warningSoft ?? this.warningSoft,
    info: info ?? this.info,
    infoSoft: infoSoft ?? this.infoSoft,
    focusRing: focusRing ?? this.focusRing,
    shadowSm: shadowSm ?? this.shadowSm,
    shadowMd: shadowMd ?? this.shadowMd,
  );

  @override
  AppTokens lerp(covariant AppTokens? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppTokens(
      canvas: mix(canvas, other.canvas),
      surfaceSelected: mix(surfaceSelected, other.surfaceSelected),
      textMuted: mix(textMuted, other.textMuted),
      accentStrong: mix(accentStrong, other.accentStrong),
      success: mix(success, other.success),
      successSoft: mix(successSoft, other.successSoft),
      warning: mix(warning, other.warning),
      warningSoft: mix(warningSoft, other.warningSoft),
      info: mix(info, other.info),
      infoSoft: mix(infoSoft, other.infoSoft),
      focusRing: mix(focusRing, other.focusRing),
      shadowSm: BoxShadow.lerpList(shadowSm, other.shadowSm, t)!,
      shadowMd: BoxShadow.lerpList(shadowMd, other.shadowMd, t)!,
    );
  }
}

extension AppTokensX on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}
