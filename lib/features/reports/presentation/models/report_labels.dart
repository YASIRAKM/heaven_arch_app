import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

// Display text and status tones for the report enums. Every mapping is an
// exhaustive switch, so a new enum value is a compile error here.

extension ExportStatusLabel on ExportStatus {
  String get label => switch (this) {
    ExportStatus.queued => 'Queued',
    ExportStatus.running => 'Running',
    ExportStatus.completed => 'Ready',
    ExportStatus.failed => 'Failed',
    ExportStatus.expired => 'Expired',
    ExportStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ExportStatus.queued || ExportStatus.running => StatusTone.info,
    ExportStatus.completed => StatusTone.success,
    ExportStatus.failed => StatusTone.danger,
    ExportStatus.expired || ExportStatus.unknown => StatusTone.neutral,
  };
}

extension ExportFormatLabel on ExportFormat {
  String get label => switch (this) {
    ExportFormat.pdf => 'PDF',
    ExportFormat.xlsx => 'XLSX',
    ExportFormat.csv => 'CSV',
    ExportFormat.unknown => 'Unknown format',
  };
}

extension ExportReportTypeLabel on ExportReportType {
  String get label => switch (this) {
    ExportReportType.dashboard => 'Business summary',
    ExportReportType.projectStatement => 'Project statement',
    ExportReportType.vendorStatement => 'Vendor statement',
    ExportReportType.payroll => 'Payroll report',
    ExportReportType.vehicles => 'Vehicle report',
    ExportReportType.cashbook => 'Cashbook',
    ExportReportType.profitLoss => 'Profit & loss',
    ExportReportType.quotation => 'Quotation',
    ExportReportType.settlement => 'Settlement certificate',
    ExportReportType.payrollRun => 'Payroll run',
    ExportReportType.unknown => 'Report',
  };
}

extension ReportProjectStatusLabel on ReportProjectStatus {
  String get label => switch (this) {
    ReportProjectStatus.planned => 'Planned',
    ReportProjectStatus.active => 'Active',
    ReportProjectStatus.onHold => 'On hold',
    ReportProjectStatus.closed => 'Closed',
    ReportProjectStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ReportProjectStatus.planned => StatusTone.info,
    ReportProjectStatus.active => StatusTone.success,
    ReportProjectStatus.onHold => StatusTone.warning,
    ReportProjectStatus.closed ||
    ReportProjectStatus.unknown => StatusTone.neutral,
  };
}

extension ReportBillStatusLabel on ReportBillStatus {
  String get label => switch (this) {
    ReportBillStatus.draft => 'Draft',
    ReportBillStatus.reviewed => 'Reviewed',
    ReportBillStatus.posted => 'Posted',
    ReportBillStatus.voided => 'Voided',
    ReportBillStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ReportBillStatus.draft => StatusTone.neutral,
    ReportBillStatus.reviewed => StatusTone.warning,
    ReportBillStatus.posted => StatusTone.success,
    ReportBillStatus.voided => StatusTone.danger,
    ReportBillStatus.unknown => StatusTone.neutral,
  };
}

extension ProjectLedgerKindLabel on ProjectLedgerKind {
  String get label => switch (this) {
    ProjectLedgerKind.quotationApproved => 'Quotation approved',
    ProjectLedgerKind.clientAdvance => 'Client advance',
    ProjectLedgerKind.materialCost => 'Material cost',
    ProjectLedgerKind.materialReturn => 'Material return',
    ProjectLedgerKind.laborAllocation => 'Labour allocation',
    ProjectLedgerKind.siteExpense => 'Site expense',
    ProjectLedgerKind.vehicleCost => 'Vehicle cost',
    ProjectLedgerKind.adjustment => 'Adjustment',
    ProjectLedgerKind.reversal => 'Reversal',
    ProjectLedgerKind.unknown => 'Other',
  };
}

extension VendorLedgerKindLabel on VendorLedgerKind {
  String get label => switch (this) {
    VendorLedgerKind.openingBalance => 'Opening balance',
    VendorLedgerKind.billPosted => 'Bill posted',
    VendorLedgerKind.returned => 'Return',
    VendorLedgerKind.payment => 'Payment',
    VendorLedgerKind.adjustment => 'Adjustment',
    VendorLedgerKind.reversal => 'Reversal',
    VendorLedgerKind.unknown => 'Other',
  };
}

extension LedgerDirectionLabel on LedgerDirection {
  String get label => switch (this) {
    LedgerDirection.credit => 'Credit',
    LedgerDirection.debit => 'Debit',
    LedgerDirection.unknown => 'Unknown',
  };
}

extension CashDirectionLabel on CashDirection {
  String get label => switch (this) {
    CashDirection.inflow => 'Inflow',
    CashDirection.outflow => 'Outflow',
    CashDirection.unknown => 'Unknown',
  };
}

extension CashAccountTypeLabel on CashAccountType {
  String get label => switch (this) {
    CashAccountType.cash => 'Cash',
    CashAccountType.bank => 'Bank',
    CashAccountType.upi => 'UPI',
    CashAccountType.unknown => 'Account',
  };
}

extension ReconciliationStateLabel on ReconciliationState {
  String get label => switch (this) {
    ReconciliationState.unreconciled => 'Unreconciled',
    ReconciliationState.reconciled => 'Reconciled',
    ReconciliationState.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ReconciliationState.unreconciled => StatusTone.warning,
    ReconciliationState.reconciled => StatusTone.success,
    ReconciliationState.unknown => StatusTone.neutral,
  };
}

extension ReportLookupKindLabel on ReportLookupKind {
  String get label => switch (this) {
    ReportLookupKind.client => 'Client',
    ReportLookupKind.project => 'Project',
    ReportLookupKind.vendor => 'Vendor',
    ReportLookupKind.employee => 'Employee',
    ReportLookupKind.vehicle => 'Vehicle',
    ReportLookupKind.account => 'Account',
  };

  /// The picker's field label. No report endpoint takes a client
  /// (`ReportQuery` has no `ClientId`), so the client picker only narrows
  /// the project picker, and its label says so.
  String get pickerLabel => switch (this) {
    ReportLookupKind.client => 'Client (narrows the project list)',
    _ => label,
  };

  /// The "no filter" choice.
  String get allLabel => switch (this) {
    ReportLookupKind.client => 'All clients',
    ReportLookupKind.project => 'All projects',
    ReportLookupKind.vendor => 'All vendors',
    ReportLookupKind.employee => 'All employees',
    ReportLookupKind.vehicle => 'All vehicles',
    ReportLookupKind.account => 'All accounts',
  };
}

/// Whether a share link still works, as text and tone. Derived from the
/// server's revoke and expiry times at `now`.
enum ShareLinkState {
  active('Active', StatusTone.success),
  revoked('Revoked', StatusTone.neutral),
  expired('Expired', StatusTone.neutral)
  ;

  const ShareLinkState(this.label, this.tone);

  final String label;
  final StatusTone tone;

  static ShareLinkState of(ShareLink link, DateTime now) {
    if (link.revokedAtUtc != null) return ShareLinkState.revoked;
    if (!link.expiresAtUtc.isAfter(now.toUtc())) return ShareLinkState.expired;
    return ShareLinkState.active;
  }
}

/// File size for display (`10.4 KB`).
String formatFileSize(int? bytes) {
  if (bytes == null) return 'Not available';
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
  return '${(kb / 1024).toStringAsFixed(1)} MB';
}
