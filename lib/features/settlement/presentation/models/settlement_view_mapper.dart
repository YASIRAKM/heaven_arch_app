import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_direction_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_figures_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_filter.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_quotation_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';

// Domain entities → View data for the settlement Views. Exhaustive
// switches, so a new enum value is a compile error here until it is mapped.

SettlementStatusView settlementStatusView(SettlementStatus status) =>
    switch (status) {
      SettlementStatus.draft => SettlementStatusView.draft,
      SettlementStatus.finalized => SettlementStatusView.finalized,
      SettlementStatus.superseded => SettlementStatusView.superseded,
      SettlementStatus.unknown => SettlementStatusView.unknown,
    };

SettlementDirectionView settlementDirectionView(SettlementDirection d) =>
    switch (d) {
      SettlementDirection.receivable => SettlementDirectionView.receivable,
      SettlementDirection.payable => SettlementDirectionView.payable,
      SettlementDirection.settled => SettlementDirectionView.settled,
      SettlementDirection.unknown => SettlementDirectionView.unknown,
    };

SettlementProjectStatusView settlementProjectStatusView(ProjectStatus s) =>
    switch (s) {
      ProjectStatus.planned => SettlementProjectStatusView.planned,
      ProjectStatus.active => SettlementProjectStatusView.active,
      ProjectStatus.onHold => SettlementProjectStatusView.onHold,
      ProjectStatus.closed => SettlementProjectStatusView.closed,
      ProjectStatus.unknown => SettlementProjectStatusView.unknown,
    };

/// The `GET /projects?status=` value of a list filter; null for all.
ProjectStatus? projectStatusOfFilter(SettlementProjectFilter filter) =>
    switch (filter) {
      SettlementProjectFilter.all => null,
      SettlementProjectFilter.planned => ProjectStatus.planned,
      SettlementProjectFilter.active => ProjectStatus.active,
      SettlementProjectFilter.onHold => ProjectStatus.onHold,
      SettlementProjectFilter.closed => ProjectStatus.closed,
    };

String _quotationStatusLabel(QuotationStatus status) => switch (status) {
  QuotationStatus.draft => 'Draft',
  QuotationStatus.submitted => 'Submitted',
  QuotationStatus.approved => 'Approved',
  QuotationStatus.rejected => 'Rejected',
  QuotationStatus.superseded => 'Superseded',
  QuotationStatus.closed => 'Closed',
  QuotationStatus.unknown => 'Unknown',
};

SettlementProjectViewData settlementProjectViewData(Project p) =>
    SettlementProjectViewData(
      id: p.id,
      name: p.name,
      clientName: p.clientName,
      status: settlementProjectStatusView(p.status),
      place: p.place,
    );

SettlementViewData settlementViewData(Settlement s) => SettlementViewData(
  id: s.id,
  projectId: s.projectId,
  projectName: s.projectName,
  clientName: s.clientName,
  settlementNumber: s.settlementNumber,
  version: s.version,
  status: settlementStatusView(s.status),
  settlementDate: s.settlementDate,
  figures: SettlementFiguresViewData(
    approvedQuotations: s.approvedQuotations,
    approvedVariations: s.approvedVariations,
    contractValue: s.contractValue,
    clientAdvances: s.clientAdvances,
    materialCostNet: s.materialCostNet,
    laborAllocated: s.laborAllocated,
    siteExpenses: s.siteExpenses,
    vehicleCosts: s.vehicleCosts,
    totalProjectCost: s.totalProjectCost,
    priorSettlements: s.priorSettlements,
    netAmount: s.netAmount,
    direction: settlementDirectionView(s.direction),
    projectMargin: s.projectMargin,
    rule: s.rule,
  ),
  quotations: [
    for (final q in s.quotations)
      SettlementQuotationViewData(
        id: q.id,
        quotationNumber: q.quotationNumber,
        version: q.version,
        isVariation: q.kind == QuotationKind.additional,
        title: q.title,
        quotationDate: q.quotationDate,
        statusLabel: _quotationStatusLabel(q.status),
        grandTotal: q.grandTotal,
      ),
  ],
  notes: s.notes,
  hasCertificate: s.certificateAttachmentId != null || s.certificateUrl != null,
  hasRecordedApprover: s.finalizedByUserId != null,
  finalizedAtUtc: s.finalizedAtUtc,
  createdAtUtc: s.createdAtUtc,
);

/// True when [settlement] is the one that closed its project: the latest
/// finalized snapshot in [history]. `FinalizeAsync` sets
/// `Project.ClosedBySettlementId`, which the API does not return (CR-4).
bool closedTheProject(Settlement settlement, List<Settlement> history) {
  final at = settlement.finalizedAtUtc;
  if (settlement.status != SettlementStatus.finalized || at == null) {
    return false;
  }
  for (final other in history) {
    final otherAt = other.finalizedAtUtc;
    if (other.id != settlement.id &&
        other.status == SettlementStatus.finalized &&
        otherAt != null &&
        otherAt.isAfter(at)) {
      return false;
    }
  }
  return true;
}
