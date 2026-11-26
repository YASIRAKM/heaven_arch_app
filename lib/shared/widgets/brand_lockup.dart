import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';

/// WorkLedger mark and name.
class BrandLockup extends StatelessWidget {
  const BrandLockup({this.subtitle = 'Heavens Architectures', super.key});

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: 'WorkLedger, $subtitle',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          CustomPaint(
            size: const Size.square(38),
            painter: _BrandMarkPainter(scheme.primary),
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: 1,
              children: [
                Text(
                  'WorkLedger',
                  style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.045 * 19,
                    color: scheme.onSurface,
                  ),
                ),
                Text(
                  subtitle,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws the SVG from the prototype's `BrandMark` on its 40-unit view box.
/// Painted directly so the app does not need `flutter_svg` for one mark.
class _BrandMarkPainter extends CustomPainter {
  const _BrandMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 40);
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.2;
    final building = Path()
      ..moveTo(6, 32)
      ..lineTo(6, 20)
      ..lineTo(13, 20)
      ..lineTo(13, 32)
      ..moveTo(14, 32)
      ..lineTo(14, 10)
      ..lineTo(21, 6)
      ..lineTo(21, 32)
      ..moveTo(22, 32)
      ..lineTo(22, 15)
      ..lineTo(29, 11)
      ..lineTo(29, 32)
      ..moveTo(4, 33)
      ..lineTo(32, 33);
    canvas
      ..drawPath(building, stroke)
      ..drawLine(
        const Offset(14, 16),
        const Offset(21, 16),
        stroke..strokeWidth = 1.7,
      );
  }

  @override
  bool shouldRepaint(_BrandMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
