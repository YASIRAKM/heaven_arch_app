import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/load_notice.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One equipment item, overhead or site expense (UX 4.7 "detail/review"),
/// with correction and void for managers and a link to its project.
class ExpenseDetailView extends StatelessWidget {
  const ExpenseDetailView({
    required this.record,
    required this.onBack,
    required this.onRetry,
    this.projectNames = const AsyncData({}),
    this.onRetryProjectNames,
    this.returnContext,
    this.onReturn,
    this.onOpenProject,
    this.onOpenAttachment,
    this.onCorrect,
    this.onVoid,
    super.key,
  });

  final AsyncValue<AssetExpense> record;

  /// Names for the linked project; a failure shows a notice, not a silent
  /// "Linked project".
  final AsyncValue<Map<String, String>> projectNames;
  final VoidCallback? onRetryProjectNames;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  final ValueChanged<String>? onOpenProject;
  final ValueChanged<String>? onOpenAttachment;

  /// Null when the role cannot change records or the record is voided.
  final VoidCallback? onCorrect;
  final VoidCallback? onVoid;

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<AssetExpense>(
      record: record,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to equipment & overheads',
      builder: (context, record, status) {
        final projectId = record.projectId;
        final openProject = onOpenProject;
        final voidedAt = record.voidedAtUtc;
        final names = projectNames.value ?? const <String, String>{};
        final retryNames = onRetryProjectNames;
        return RecordDetailLayout(
          eyebrow: 'Operations · ${record.kind.label}',
          title: record.name,
          subtitle: '${record.category} · ${formatDate(record.entryDate)}',
          status: StatusBadge(
            label: record.status.label,
            tone: record.status.tone,
          ),
          isRefreshing: status.isRefreshing,
          refreshError: status.error == null
              ? null
              : asyncErrorMessage(status.error),
          returnContext: returnContext,
          onReturn: onReturn,
          actions: [
            if (projectId != null && openProject != null)
              ModuleAction(
                label: 'Open project',
                icon: LucideIcons.externalLink,
                emphasis: ModuleActionEmphasis.quiet,
                onPressed: () => openProject(projectId),
              ),
            if (onCorrect case final correct?)
              ModuleAction(
                label: 'Correct',
                icon: LucideIcons.pencil,
                onPressed: correct,
              ),
            if (onVoid case final voidRecord?)
              ModuleAction(
                label: 'Void',
                icon: LucideIcons.ban,
                onPressed: voidRecord,
              ),
          ],
          notices: [
            if (record.isVoided)
              Callout(
                tone: CalloutTone.warning,
                message:
                    'Voided${voidedAt == null ? '' : ' on ${formatDateTime(voidedAt)}'}'
                    '${record.voidReason == null ? '' : ': ${record.voidReason}'}. '
                    'Its postings were reversed.',
              ),
            if (projectId != null && projectNames.hasError)
              LoadNotice(
                subject: 'The project name',
                error: projectNames.error,
                retryLabel: 'Reload project name',
                onRetry: retryNames ?? onRetry,
              ),
          ],
          sections: [
            SurfaceCard(
              title: 'Record',
              child: DetailFieldList(
                layout: DetailFieldLayout.grid,
                fields: [
                  DetailField(label: 'Kind', value: record.kind.label),
                  DetailField(label: 'Category', value: record.category),
                  DetailField(
                    label: 'Date',
                    value: formatDate(record.entryDate),
                  ),
                  DetailField(
                    label: 'Quantity',
                    value: record.quantity.toString(),
                  ),
                  DetailField(
                    label: 'Amount',
                    value: formatMoney(record.amount),
                  ),
                  if (record.kind == AssetExpenseKind.asset)
                    DetailField(label: 'Condition', value: record.condition),
                  DetailField(label: 'Notes', value: record.notes),
                  DetailField(label: 'Source', value: record.sourceMode.label),
                ],
              ),
            ),
            SurfaceCard(
              title: 'Payment & allocation',
              child: DetailFieldList(
                layout: DetailFieldLayout.grid,
                fields: [
                  DetailField(
                    label: 'Payment',
                    value: record.paidFromCashAccount
                        ? 'Paid from a cash or bank account'
                        : 'Owed to the vendor',
                  ),
                  DetailField(label: 'Payment mode', value: record.mode?.label),
                  DetailField(label: 'Vendor', value: record.vendorName),
                  DetailField(
                    label: 'Project',
                    value: projectId == null
                        ? 'Not allocated'
                        : names[projectId] ?? 'Linked project',
                  ),
                  DetailField(
                    label: 'Vehicle',
                    value: record.vehicleId == null ? 'None' : 'Linked vehicle',
                  ),
                  if (record.attachmentId case final attachmentId?)
                    DetailField(
                      label: 'Attachment',
                      value: 'View attached file',
                      onTap: onOpenAttachment == null
                          ? null
                          : () => onOpenAttachment!(attachmentId),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
