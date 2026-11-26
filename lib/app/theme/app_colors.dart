import 'package:flutter/material.dart';

/// WorkLedger color tokens, copied from the prototype's
/// `src/styles/tokens.css`. These are the only hex values in the app.
enum AppColors {
  light(
    canvas: Color(0xFFF5F7FA),
    surface: Color(0xFFFFFFFF),
    surfaceRaised: Color(0xFFF1F4F7),
    surfaceSelected: Color(0xFFE7F3F2),
    textPrimary: Color(0xFF172433),
    textSecondary: Color(0xFF5E6B78),
    textMuted: Color(0xFF8995A1),
    border: Color(0xFFE0E6EC),
    borderStrong: Color(0xFFD1D9E1),
    accent: Color(0xFF16796F),
    accentStrong: Color(0xFF126B63),
    accentSoft: Color(0xFFE8F4F2),
    accentInk: Color(0xFF105D56),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF24734B),
    successSoft: Color(0xFFE5F5EC),
    warning: Color(0xFF986300),
    warningSoft: Color(0xFFFFF4DC),
    danger: Color(0xFFB33D43),
    dangerSoft: Color(0xFFFAE8E8),
    onDanger: Color(0xFFFFFFFF),
    info: Color(0xFF3F6F9C),
    infoSoft: Color(0xFFE8F1FA),
    focusRing: Color(0x3016796F),
    shadowSm: [
      BoxShadow(
        color: Color(0x0B142332),
        offset: Offset(0, 1),
        blurRadius: 2,
      ),
    ],
    shadowMd: [
      BoxShadow(
        color: Color(0x1A142332),
        offset: Offset(0, 12),
        blurRadius: 30,
      ),
    ],
  ),

  dark(
    canvas: Color(0xFF10161D),
    surface: Color(0xFF18212B),
    surfaceRaised: Color(0xFF202B36),
    surfaceSelected: Color(0xFF203E3B),
    textPrimary: Color(0xFFF1F5F7),
    textSecondary: Color(0xFFB6C1CA),
    textMuted: Color(0xFF8997A3),
    border: Color(0xFF303D49),
    borderStrong: Color(0xFF42515D),
    accent: Color(0xFF55B9AA),
    accentStrong: Color(0xFF70CCBC),
    accentSoft: Color(0xFF203B38),
    accentInk: Color(0xFFC5F3EB),
    onAccent: Color(0xFF10201E),
    success: Color(0xFF78D39E),
    successSoft: Color(0xFF1D382B),
    warning: Color(0xFFE7B75C),
    warningSoft: Color(0xFF3C311E),
    danger: Color(0xFFF07D80),
    dangerSoft: Color(0xFF3B2529),
    // The prototype uses white here, which is only 2.64:1 on this danger.
    onDanger: Color(0xFF10201E),
    info: Color(0xFF87B9E9),
    infoSoft: Color(0xFF1E3041),
    focusRing: Color(0x3D55B9AA),
    shadowSm: [
      BoxShadow(
        color: Color(0x2E000000),
        offset: Offset(0, 1),
        blurRadius: 2,
      ),
    ],
    shadowMd: [
      BoxShadow(
        color: Color(0x59000000),
        offset: Offset(0, 16),
        blurRadius: 34,
      ),
    ],
  )
  ;

  const AppColors({
    required this.canvas,
    required this.surface,
    required this.surfaceRaised,
    required this.surfaceSelected,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.borderStrong,
    required this.accent,
    required this.accentStrong,
    required this.accentSoft,
    required this.accentInk,
    required this.onAccent,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.danger,
    required this.dangerSoft,
    required this.onDanger,
    required this.info,
    required this.infoSoft,
    required this.focusRing,
    required this.shadowSm,
    required this.shadowMd,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceRaised;
  final Color surfaceSelected;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color borderStrong;
  final Color accent;
  final Color accentStrong;
  final Color accentSoft;
  final Color accentInk;
  final Color onAccent;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color danger;
  final Color dangerSoft;
  final Color onDanger;
  final Color info;
  final Color infoSoft;
  final Color focusRing;
  final List<BoxShadow> shadowSm;
  final List<BoxShadow> shadowMd;
}
