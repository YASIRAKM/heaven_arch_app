import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/file_attachment.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_labels.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/capture_draft_section.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/record_detail_scaffold.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Capture review (UX §4.5 "Editable draft → Review & confirm"). Actions
/// are null when the role or state does not allow them.
class CaptureDetailView extends StatelessWidget {
  const CaptureDetailView({
    required this.capture,
    required this.vendorNames,
    required this.projectNames,
    required this.onRetry,
    required this.onBack,
    this.returnContext,
    this.onReturn,
    this.onReview,
    this.onConfirm,
    this.showConfirm = false,
    this.confirmBlockedReason,
    this.onReject,
    this.onReprocess,
    this.onOpenBill,
    this.onOpenAttachment,
    this.busy = false,
    super.key,
  });

  final AsyncValue<Capture> capture;

  /// Names by id, for the draft's vendor and project.
  final Map<String, String> vendorNames;
  final Map<String, String> projectNames;
  final VoidCallback onRetry;
  final VoidCallback onBack;
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;
  final VoidCallback? onReview;
  final VoidCallback? onConfirm;
  final bool showConfirm;
  final String? confirmBlockedReason;

  final VoidCallback? onReject;
  final VoidCallback? onReprocess;

  /// Opens the bill a confirmed capture created.
  final VoidCallback? onOpenBill;
  final ValueChanged<FileAttachment>? onOpenAttachment;
  final bool busy;

  List<ModuleAction> _actions() => [
    if (onOpenBill case final open?)
      ModuleAction(
        label: 'Open posted bill',
        icon: LucideIcons.receipt,
        onPressed: open,
      ),
    if (onReview case final review?)
      ModuleAction(
        label: 'Review draft',
        icon: LucideIcons.pencil,
        onPressed: busy ? null : review,
      ),
    if (showConfirm)
      ModuleAction(
        label: 'Confirm & post bill',
        icon: LucideIcons.circleCheck,
        emphasis: ModuleActionEmphasis.primary,
        onPressed: busy || confirmBlockedReason != null ? null : onConfirm,
        disabledReason: confirmBlockedReason,
      ),
    if (onReprocess case final reprocess?)
      ModuleAction(
        label: 'Reprocess',
        icon: LucideIcons.refreshCw,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: busy ? null : reprocess,
      ),
    if (onReject case final reject?)
      ModuleAction(
        label: 'Reject',
        icon: LucideIcons.ban,
        emphasis: ModuleActionEmphasis.quiet,
        onPressed: busy ? null : reject,
      ),
  ];

  @override
  Widget build(BuildContext context) {
    return RecordDetailScaffold<Capture>(
      record: capture,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: 'Back to materials',
      builder: (context, capture, status) {
        final error = capture.processingError;
        final rejectReason = capture.rejectReason;
        final reviewed = capture.reviewed;
        final original = capture.original;
        final net = capture.reviewedNetAmount;
        return RecordDetailLayout(
          eyebrow: 'Materials · capture',
          title: '${capture.mode.label} capture',
          subtitle: 'Captured ${formatDateTime(capture.createdAtUtc)}',
          status: StatusBadge(
            label: capture.state.label,
            tone: capture.state.tone,
          ),
          isRefreshing: status.isRefreshing,
          refreshError: status.error == null
              ? null
              : asyncErrorMessage(status.error),
          returnContext: returnContext,
          onReturn: onReturn,
          actions: _actions(),
          notices: [
            if (error != null)
              Callout(message: error, tone: CalloutTone.warning),
            if (rejectReason != null)
              Callout(
                message: 'Rejected: $rejectReason',
                tone: CalloutTone.danger,
              ),
            const Callout(
              message:
                  'Extracted values are suggestions. Confirming creates the '
                  'bill and posts it: project credit is debited and vendor '
                  'payable increases. No cash moves.',
            ),
          ],
          sections: [
            SurfaceCard(
              title: 'Capture',
              child: DetailFieldList(
                fields: [
                  DetailField(label: 'Source', value: capture.mode.label),
                  DetailField(label: 'Creates', value: capture.target.label),
                  DetailField(label: 'Reader', value: capture.provider),
                  DetailField(
                    label: 'Confidence',
                    value: capture.confidence?.toString(),
                  ),
                  DetailField(
                    label: 'Reviewed net',
                    value: net == null ? null : formatMoney(net),
                  ),
                  DetailField(
                    label: 'Reviewed',
                    value: _time(capture.reviewedAtUtc),
                  ),
                  DetailField(
                    label: 'Confirmed',
                    value: _time(capture.confirmedAtUtc),
                  ),
                ],
              ),
            ),
            SurfaceCard(
              title: 'Source files',
              child: capture.attachments.isEmpty
                  ? const DetailFieldList(
                      fields: [DetailField(label: 'Files', value: 'None')],
                    )
                  : DetailFieldList(
                      fields: [
                        for (final file in capture.attachments)
                          DetailField(
                            label: file.contentType,
                            value: file.originalFileName,
                            onTap: onOpenAttachment == null
                                ? null
                                : () => onOpenAttachment!(file),
                          ),
                      ],
                    ),
            ),
            if (capture.transcript case final transcript?)
              SurfaceCard(
                title: 'Transcript',
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(transcript),
                ),
              ),
            if (reviewed != null)
              _Draft(
                title: 'Reviewed draft',
                draft: reviewed,
                vendorNames: vendorNames,
                projectNames: projectNames,
              ),
            if (original != null)
              _Draft(
                title: 'Original extraction',
                draft: original,
                vendorNames: vendorNames,
                projectNames: projectNames,
              ),
          ],
        );
      },
    );
  }

  static String? _time(DateTime? utc) =>
      utc == null ? null : formatDateTime(utc);
}

class _Draft extends StatelessWidget {
  const _Draft({
    required this.title,
    required this.draft,
    required this.vendorNames,
    required this.projectNames,
  });

  final String title;
  final CaptureDraft draft;
  final Map<String, String> vendorNames;
  final Map<String, String> projectNames;

  @override
  Widget build(BuildContext context) => CaptureDraftSection(
    title: title,
    draft: draft,
    vendorName: draft.vendorId == null
        ? draft.vendorName
        : vendorNames[draft.vendorId] ?? draft.vendorName,
    projectName: draft.projectId == null ? null : projectNames[draft.projectId],
  );
}
