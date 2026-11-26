import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

// Shared because the materials and bills modules both show it (F15). Both
// ports come from the one React `BillReviewPreview`, so only the copy
// differs between them.

/// Port of React `BillReviewPreview` (`ModuleExtras.tsx`, shared by the
/// materials and bills modules) without its sample bill: the Draft →
/// Reviewed → Posted steps and what posting does to each ledger
/// (`endpoints.md` §4 posting rules).
class BillFlowPanel extends StatelessWidget {
  /// The materials module copy.
  const BillFlowPanel({super.key})
    : title = 'How a bill moves',
      subtitle = 'Capture · review · post',
      _effectSuffix = '',
      _stagesLabel = 'Workflow stages';

  /// The bills review module copy.
  const BillFlowPanel.review({super.key})
    : title = 'Source and net calculation',
      subtitle = 'Draft · review · post',
      _effectSuffix = ' when posted',
      _stagesLabel = 'Bill stages';

  final String title;
  final String subtitle;
  final String _effectSuffix;
  final String _stagesLabel;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: title,
      subtitle: subtitle,
      footnote:
          'Posting is not payment. A vendor payment, recorded separately, '
          'reduces the payable and records the cash outflow.',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            _Steps(label: _stagesLabel),
            _Effect(
              icon: LucideIcons.arrowDownRight,
              label: 'Project credit',
              effect: 'Debited by the net bill$_effectSuffix',
            ),
            _Effect(
              icon: LucideIcons.arrowUpRight,
              label: 'Vendor payable',
              effect: 'Increased by the net bill$_effectSuffix',
            ),
            const _Effect(
              icon: LucideIcons.check,
              label: 'Cashbook',
              effect: 'No entry when a bill posts',
            ),
          ],
        ),
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  const _Steps({required this.label});

  final String label;

  static const _steps = ['Draft', 'Reviewed', 'Posted'];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      container: true,
      label: '$label: Draft, Reviewed, Posted',
      excludeSemantics: true,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final (index, step) in _steps.indexed) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: context.tokens.surfaceSelected,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${index + 1} · $step',
                style: context.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurface,
                ),
              ),
            ),
            if (index < _steps.length - 1)
              Icon(
                LucideIcons.arrowRight,
                size: 14,
                color: scheme.onSurfaceVariant,
              ),
          ],
        ],
      ),
    );
  }
}

class _Effect extends StatelessWidget {
  const _Effect({
    required this.icon,
    required this.label,
    required this.effect,
  });

  final IconData icon;
  final String label;
  final String effect;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          ExcludeSemantics(
            child: Icon(icon, size: 15, color: scheme.onSurfaceVariant),
          ),
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              effect,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
