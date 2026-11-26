import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Draft → Submitted → Approved or Rejected (React `FlowSteps` in
/// `QuotationPreview`). Each step reads its state in text, not only colour.
class QuotationFlowSteps extends StatelessWidget {
  const QuotationFlowSteps({required this.status, super.key});

  final QuotationStatus status;

  @override
  Widget build(BuildContext context) {
    final decision = status == QuotationStatus.rejected
        ? 'Rejected'
        : 'Approved';
    final current = switch (status) {
      QuotationStatus.draft => 0,
      QuotationStatus.submitted => 1,
      QuotationStatus.approved || QuotationStatus.rejected => 2,
      // Superseded and closed versions went through the whole flow.
      QuotationStatus.superseded || QuotationStatus.closed => 3,
      QuotationStatus.unknown => -1,
    };
    final steps = ['Draft', 'Submitted', decision];
    return Semantics(
      container: true,
      label: 'Workflow stages',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final (index, step) in steps.indexed)
            _Step(
              number: index + 1,
              label: step,
              done: index < current,
              isCurrent: index == current,
            ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.label,
    required this.done,
    required this.isCurrent,
  });

  final int number;
  final String label;
  final bool done;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final active = done || isCurrent;
    final state = done
        ? 'done'
        : isCurrent
        ? 'current'
        : 'not reached';
    // Its own node, so a screen reader announces each step instead of
    // merging them into the "Workflow stages" container label.
    return Semantics(
      container: true,
      label: 'Step $number, $label, $state',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? scheme.primaryContainer : scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isCurrent ? scheme.primary : scheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (done)
              Icon(LucideIcons.check, size: 13, color: scheme.primary)
            else
              Text('$number', style: context.textTheme.labelSmall),
            Flexible(
              child: Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  fontWeight: isCurrent ? FontWeight.w700 : null,
                  color: active
                      ? scheme.onPrimaryContainer
                      : scheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
