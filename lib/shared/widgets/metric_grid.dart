import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

enum MetricTone { neutral, positive, warning }

/// One summary figure. [value] is already formatted for display.
final class MetricData {
  const MetricData({
    required this.label,
    required this.value,
    required this.icon,
    this.note,
    this.tone = MetricTone.neutral,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? note;
  final MetricTone tone;
}

/// Summary figures: 4 columns on expanded and 2 otherwise, dropping to 1 when
/// a cell would be too narrow, as at 320 wide with large text.
class MetricGrid extends StatelessWidget {
  const MetricGrid({required this.metrics, super.key});

  static const double _gap = 14;
  static const double _minCellWidth = 150;

  final List<MetricData> metrics;

  @override
  Widget build(BuildContext context) {
    final target = context.screenSizeClass == ScreenSize.expanded ? 4 : 2;
    final minCell = MediaQuery.textScalerOf(context).scale(_minCellWidth);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final fit = ((width + _gap) / (minCell + _gap)).floor();
        final columns = math.max(1, math.min(target, fit));
        final cellWidth = (width - _gap * (columns - 1)) / columns;
        return Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            for (final metric in metrics)
              SizedBox(
                key: ValueKey(metric.label),
                width: cellWidth,
                child: _MetricCard(metric: metric),
              ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric});

  final MetricData metric;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = context.colorScheme;
    final (iconBackground, iconColor) = switch (metric.tone) {
      MetricTone.neutral => (
        scheme.surfaceContainerHigh,
        scheme.onSurfaceVariant,
      ),
      MetricTone.positive => (scheme.primaryContainer, scheme.primary),
      MetricTone.warning => (tokens.warningSoft, tokens.warning),
    };
    final note = metric.note;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: note == null
          ? '${metric.label}: ${metric.value}'
          : '${metric.label}: ${metric.value}. $note',
      child: Container(
        constraints: const BoxConstraints(minHeight: 96),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(AppLayout.radiusCard),
          boxShadow: tokens.shadowSm,
        ),
        child: Row(
          spacing: 13,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(metric.icon, size: 19, color: iconColor),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    metric.label,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    metric.value,
                    style: AppTypography.metricValue(
                      context.screenSizeClass,
                    ).copyWith(color: scheme.onSurface),
                  ),
                  if (note != null)
                    Text(
                      note,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
