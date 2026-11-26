import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';

/// Every quotation write is `ManageOperations` (Owner, Administrator) in
/// `endpoints.md` §6.2. Site Supervisors and Viewers read only. This only
/// chooses what to show; the API enforces it.
bool canManageQuotations(UserRole? role) =>
    role == UserRole.owner || role == UserRole.administrator;

/// Shown on writes a closed project refuses (`PROJECT_CLOSED`).
const quotationProjectClosedReason =
    'This project is closed. Quotations cannot be created, edited, approved '
    'or revised until it is reopened.';

/// Which actions a quotation version offers, mirroring the server's
/// `QuotationLifecycle` checks and its project-open check
/// (`EnsureProjectOpenAsync`, run by edit, approve and revise but not by
/// submit or reject) so the UI does not offer what will be refused. The
/// server still decides, and its message is shown if it refuses.
@immutable
final class QuotationActionAvailability {
  const QuotationActionAvailability({
    this.canEdit = false,
    this.canSubmit = false,
    this.canDecide = false,
    this.canRevise = false,
    this.editBlockedReason,
    this.approveBlockedReason,
    this.reviseBlockedReason,
  });

  factory QuotationActionAvailability.of(
    Quotation quotation, {
    required bool canManage,
    List<QuotationSummary> versions = const [],
    bool projectClosed = false,
  }) {
    if (!canManage) return const QuotationActionAvailability();
    final status = quotation.status;
    final revisable = switch (status) {
      QuotationStatus.submitted ||
      QuotationStatus.approved ||
      QuotationStatus.rejected => true,
      _ => false,
    };
    final openRevision = versions.any(
      (v) =>
          v.id != quotation.id &&
          v.quotationNumber == quotation.quotationNumber &&
          (v.status == QuotationStatus.draft ||
              v.status == QuotationStatus.submitted),
    );
    final canEdit = status == QuotationStatus.draft;
    final canDecide = status == QuotationStatus.submitted;
    final closed = projectClosed ? quotationProjectClosedReason : null;
    return QuotationActionAvailability(
      canEdit: canEdit,
      canSubmit: status == QuotationStatus.draft,
      canDecide: canDecide,
      canRevise: revisable,
      editBlockedReason: canEdit ? closed : null,
      approveBlockedReason: canDecide ? closed : null,
      reviseBlockedReason: !revisable
          ? null
          : closed ??
                (openRevision
                    ? 'A draft or submitted revision of this quotation '
                          'already exists.'
                    : null),
    );
  }

  final bool canEdit;
  final bool canSubmit;

  /// Approve or reject.
  final bool canDecide;
  final bool canRevise;

  /// Set when editing is offered by status but the project is closed.
  final String? editBlockedReason;

  /// Set when approving is offered by status but the project is closed.
  /// Rejecting has no project-open check on the server and stays enabled.
  final String? approveBlockedReason;

  /// Set when revising is offered but would be refused.
  final String? reviseBlockedReason;
}
