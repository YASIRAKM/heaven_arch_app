// Enums from the API's `Domain/Enums/Enums.cs`. Every enum ends in `unknown`
// so a value added on the server later cannot crash this app version.

/// `ProjectCategory`.
enum ProjectCategory { newBuilding, renovation, alteration, unknown }

/// `ProjectStatus`. `closed` is set only by finalizing a settlement; the
/// project form never offers it (`ProjectRequestValidator`).
enum ProjectStatus { planned, active, onHold, closed, unknown }

/// `ProjectAttachmentType`: the plan categories of a project.
enum ProjectAttachmentType { threeD, groundFloor, firstFloor, other, unknown }

/// `LedgerDirection`.
enum LedgerDirection { credit, debit, unknown }

/// `ProjectLedgerKind`: what posted a project ledger entry.
enum ProjectLedgerKind {
  quotationApproved,
  clientAdvance,
  materialCost,
  materialReturn,
  laborAllocation,
  siteExpense,
  vehicleCost,
  adjustment,
  reversal,
  unknown,
}

/// `UserRole` of a business member, as listed on project assignments.
enum MemberRole { owner, administrator, siteSupervisor, viewer, unknown }

/// `QuotationKind`.
enum QuotationKind { initial, additional, unknown }

/// `QuotationStatus`.
enum QuotationStatus {
  draft,
  submitted,
  approved,
  rejected,
  superseded,
  closed,
  unknown,
}

/// `MaterialBillStatus`.
enum MaterialBillStatus { draft, reviewed, posted, voided, unknown }

/// `SettlementStatus`.
enum SettlementStatus { draft, finalized, superseded, unknown }

/// `SettlementDirection`.
enum SettlementDirection { receivable, payable, settled, unknown }

/// `ExportFormat`. The app asks only for [pdf], [xlsx] or [csv].
enum ProjectExportFormat { pdf, xlsx, csv, unknown }

/// `ExportStatus`. Exports render inline, so a fresh one is [completed] or
/// [failed]; [expired] once the file is removed after retention.
enum ProjectExportStatus {
  queued,
  running,
  completed,
  failed,
  expired,
  unknown,
}
