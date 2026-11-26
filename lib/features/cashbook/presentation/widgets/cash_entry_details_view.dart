import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_entry_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_movement_links.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// One cashbook movement's source details (React row action "View cash
/// source"), shown as a dialog, full screen on compact.
///
/// The reconcile toggle reports [isSubmitting] and [failure] from the page;
/// the new state is shown only after the server confirms, when the page
/// passes the refreshed [entry].
class CashEntryDetailsView extends StatelessWidget {
  const CashEntryDetailsView({
    required this.entry,
    required this.onClose,
    this.onToggleReconciled,
    this.reconcileDisabledReason,
    this.onOpenProject,
    this.linked = const [],
    this.onOpenLinked,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final CashEntryViewData entry;
  final VoidCallback onClose;

  /// Marks the entry reconciled, or unreconciled when it already is.
  final VoidCallback? onToggleReconciled;
  final String? reconcileDisabledReason;

  /// Opens the linked project; null when there is none.
  final VoidCallback? onOpenProject;

  /// Movements in the loaded period linked by the API's ids: the other
  /// transfer leg, the reversal or the reversed entry.
  final List<CashLinkedMovementViewData> linked;

  /// Opens a linked movement by id; null disables the open buttons.
  final ValueChanged<String>? onOpenLinked;
  final bool isSubmitting;
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final failure = this.failure;
    final badge = reconciliationBadge(isReconciled: entry.isReconciled);
    final openProject = onOpenProject;
    final onToggle = onToggleReconciled;
    final toggleLabel = entry.isReconciled
        ? 'Mark unreconciled'
        : 'Mark reconciled';
    final toggle = onToggle == null
        ? Tooltip(
            message: reconcileDisabledReason ?? '',
            child: FilledButton(onPressed: null, child: Text(toggleLabel)),
          )
        : SubmitButton(
            label: toggleLabel,
            isSubmitting: isSubmitting,
            onPressed: onToggle,
          );
    return ModuleDialogFrame(
      title: entry.description,
      subtitle: 'Money · cash movement',
      busy: isSubmitting,
      maxWidth: 560,
      onClose: onClose,
      actions: [
        OutlinedButton(
          onPressed: isSubmitting ? null : onClose,
          child: const Text('Close'),
        ),
        if (openProject != null)
          OutlinedButton(
            onPressed: isSubmitting ? null : openProject,
            child: const Text('Open project'),
          ),
        toggle,
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (failure != null)
            Callout(message: failureMessage(failure), tone: CalloutTone.danger),
          DetailFieldList(
            fields: [
              DetailField(label: 'Date', value: formatDate(entry.date)),
              DetailField(label: 'Account', value: entry.accountName),
              DetailField(label: 'Direction', value: entry.direction.label),
              DetailField(
                label: 'Amount',
                child: Text(
                  formatMoney(entry.amount),
                  style: AppTypography.amount.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),
              DetailField(label: 'Source', value: entry.sourceLabel),
              DetailField(
                label: 'Reconciliation',
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: StatusBadge(label: badge.label, tone: badge.tone),
                ),
              ),
              if (entry.isReversal)
                const DetailField(
                  label: 'Correction',
                  value: 'This entry reverses an earlier one.',
                ),
              if (entry.isReversed)
                const DetailField(
                  label: 'Correction',
                  value: 'A later entry reverses this one.',
                ),
            ],
          ),
          if (linked.isNotEmpty)
            _LinkedMovements(
              linked: linked,
              onOpen: isSubmitting ? null : onOpenLinked,
            ),
          Text(
            'Cashbook entries are corrected by a reversal from the source '
            'module, never by editing the entry.',
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// The linked movements, each with an open action.
class _LinkedMovements extends StatelessWidget {
  const _LinkedMovements({required this.linked, required this.onOpen});

  final List<CashLinkedMovementViewData> linked;
  final ValueChanged<String>? onOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        Text('Linked movements', style: context.textTheme.titleSmall),
        for (final m in linked) _LinkedMovementRow(movement: m, onOpen: onOpen),
      ],
    );
  }
}

class _LinkedMovementRow extends StatelessWidget {
  const _LinkedMovementRow({required this.movement, required this.onOpen});

  final CashLinkedMovementViewData movement;
  final ValueChanged<String>? onOpen;

  @override
  Widget build(BuildContext context) {
    final open = onOpen;
    final summary = [
      movement.accountName,
      formatDate(movement.date),
      '${movement.direction.label} ${formatMoney(movement.amount)}',
    ].join(' · ');
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                movement.relation.label,
                style: context.textTheme.labelLarge,
              ),
              Text(
                summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: open == null ? null : () => open(movement.id),
          child: Semantics(
            label: 'Open ${movement.relation.label.toLowerCase()}',
            excludeSemantics: true,
            child: const Text('Open'),
          ),
        ),
      ],
    );
  }
}
