import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';
import 'package:intl/intl.dart';

// Shared because the projects and clients features both show them (F15).
// `shared/` may import a feature's domain types only, never its data,
// presentation or wiring.
//
// User-facing labels and status tones for the projects enums. Each is an
// exhaustive switch, so a new enum value is a compile error here.

extension ProjectCategoryLabel on ProjectCategory {
  String get label => switch (this) {
    ProjectCategory.newBuilding => 'New building',
    ProjectCategory.renovation => 'Renovation',
    ProjectCategory.alteration => 'Alteration',
    ProjectCategory.unknown => 'Other',
  };
}

extension ProjectStatusLabel on ProjectStatus {
  String get label => switch (this) {
    ProjectStatus.planned => 'Planned',
    ProjectStatus.active => 'Active',
    ProjectStatus.onHold => 'On hold',
    ProjectStatus.closed => 'Closed',
    ProjectStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    ProjectStatus.active => StatusTone.success,
    ProjectStatus.planned => StatusTone.info,
    ProjectStatus.onHold => StatusTone.warning,
    ProjectStatus.closed => StatusTone.neutral,
    ProjectStatus.unknown => StatusTone.neutral,
  };
}

extension ProjectAttachmentTypeLabel on ProjectAttachmentType {
  String get label => switch (this) {
    ProjectAttachmentType.threeD => '3D render',
    ProjectAttachmentType.groundFloor => 'Ground floor plan',
    ProjectAttachmentType.firstFloor => 'First floor plan',
    ProjectAttachmentType.other => 'Other project files',
    ProjectAttachmentType.unknown => 'Other',
  };
}

extension ProjectLedgerKindLabel on ProjectLedgerKind {
  String get label => switch (this) {
    ProjectLedgerKind.quotationApproved => 'Approved quotation',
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

extension LedgerDirectionLabel on LedgerDirection {
  String get label => switch (this) {
    LedgerDirection.credit => 'Credit',
    LedgerDirection.debit => 'Debit',
    LedgerDirection.unknown => 'Unknown',
  };
}

extension MemberRoleLabel on MemberRole {
  String get label => switch (this) {
    MemberRole.owner => 'Owner',
    MemberRole.administrator => 'Administrator',
    MemberRole.siteSupervisor => 'Site supervisor',
    MemberRole.viewer => 'Viewer',
    MemberRole.unknown => 'Member',
  };
}

extension QuotationStatusLabel on QuotationStatus {
  String get label => switch (this) {
    QuotationStatus.draft => 'Draft',
    QuotationStatus.submitted => 'Submitted',
    QuotationStatus.approved => 'Approved',
    QuotationStatus.rejected => 'Rejected',
    QuotationStatus.superseded => 'Superseded',
    QuotationStatus.closed => 'Closed',
    QuotationStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    QuotationStatus.approved => StatusTone.success,
    QuotationStatus.submitted => StatusTone.warning,
    QuotationStatus.rejected => StatusTone.danger,
    QuotationStatus.draft => StatusTone.info,
    QuotationStatus.superseded => StatusTone.neutral,
    QuotationStatus.closed => StatusTone.neutral,
    QuotationStatus.unknown => StatusTone.neutral,
  };
}

extension QuotationKindLabel on QuotationKind {
  String get label => switch (this) {
    QuotationKind.initial => 'Initial',
    QuotationKind.additional => 'Variation',
    QuotationKind.unknown => 'Other',
  };
}

extension MaterialBillStatusLabel on MaterialBillStatus {
  String get label => switch (this) {
    MaterialBillStatus.draft => 'Draft',
    MaterialBillStatus.reviewed => 'Reviewed',
    MaterialBillStatus.posted => 'Posted',
    MaterialBillStatus.voided => 'Voided',
    MaterialBillStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    MaterialBillStatus.posted => StatusTone.success,
    MaterialBillStatus.reviewed => StatusTone.info,
    MaterialBillStatus.draft => StatusTone.warning,
    MaterialBillStatus.voided => StatusTone.neutral,
    MaterialBillStatus.unknown => StatusTone.neutral,
  };
}

extension SettlementStatusLabel on SettlementStatus {
  String get label => switch (this) {
    SettlementStatus.draft => 'Draft',
    SettlementStatus.finalized => 'Finalized',
    SettlementStatus.superseded => 'Superseded',
    SettlementStatus.unknown => 'Unknown',
  };

  StatusTone get tone => switch (this) {
    SettlementStatus.finalized => StatusTone.success,
    SettlementStatus.draft => StatusTone.warning,
    SettlementStatus.superseded => StatusTone.neutral,
    SettlementStatus.unknown => StatusTone.neutral,
  };
}

extension SettlementDirectionLabel on SettlementDirection {
  String get label => switch (this) {
    SettlementDirection.receivable => 'Receivable from client',
    SettlementDirection.payable => 'Payable to client',
    SettlementDirection.settled => 'Settled',
    SettlementDirection.unknown => 'Unknown',
  };
}

final _grouping = NumberFormat.decimalPattern('en_IN');

/// An area in square feet with Indian digit grouping (`3,240.5 sq ft`),
/// exact on [Decimal]: trailing zero decimals are dropped.
String formatArea(Decimal sqft) {
  final whole = sqft.truncate();
  final fraction = (sqft - whole).abs();
  final wholeBig = whole.toBigInt();
  final wholeText = wholeBig.isValidInt
      ? _grouping.format(wholeBig.toInt())
      : wholeBig.toString();
  final sign = sqft < Decimal.zero && wholeBig == BigInt.zero ? '-' : '';
  final fractionText = fraction == Decimal.zero
      ? ''
      : fraction.toString().substring(1);
  return '$sign$wholeText$fractionText sq ft';
}

/// File size for a plan or document (`70 B`, `1.2 KB`, `3.4 MB`).
String formatFileSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
  return '${(kb / 1024).toStringAsFixed(1)} MB';
}
