import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The run lifecycle as steps (React `FlowSteps` in `PayrollPreview`), using
/// the API's states: Draft → Approved · unpaid → Paid. A cancelled or
/// unknown run shows no current step. Each step is labelled in text, so the
/// state is never conveyed by color alone.
class PayrollFlowSteps extends StatelessWidget {
  const PayrollFlowSteps({required this.status, super.key});

  final PayrollRunStatus status;

  static const _steps = ['Draft snapshot', 'Approved · unpaid', 'Paid'];

  int? get _current => switch (status) {
    PayrollRunStatus.draft => 0,
    PayrollRunStatus.approved => 1,
    PayrollRunStatus.paid => 2,
    PayrollRunStatus.cancelled || PayrollRunStatus.unknown => null,
  };

  @override
  Widget build(BuildContext context) {
    final current = _current;
    return Semantics(
      container: true,
      label: current == null
          ? 'Payroll steps'
          : 'Payroll steps, step ${current + 1} of ${_steps.length}: '
                '${_steps[current]}',
      child: ExcludeSemantics(
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (index, label) in _steps.indexed)
              _Step(
                label: label,
                done: current != null && index < current,
                active: index == current,
              ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.label, required this.done, required this.active});

  final String label;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: active ? tokens.surfaceSelected : null,
        border: Border.all(
          color: active ? scheme.primary : scheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(AppLayout.radiusControl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          Icon(
            done
                ? LucideIcons.circleCheck
                : (active ? LucideIcons.arrowRight : LucideIcons.circle),
            size: 14,
            color: done ? tokens.success : scheme.onSurfaceVariant,
          ),
          Flexible(
            child: Text(
              done ? '$label · done' : label,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: active ? FontWeight.w700 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
