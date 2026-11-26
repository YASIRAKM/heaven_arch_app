import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project_records.freezed.dart';

// Read-only summaries of records other modules own, shown in the project
// workspace tabs. Only the fields the workspace shows are kept; the owning
// module (quotations, bills, settlement) has the full record.

/// `QuotationSummaryDto` from `GET /projects/{id}/quotations`.
@freezed
abstract class ProjectQuotation with _$ProjectQuotation {
  const factory ProjectQuotation({
    required String id,
    required String quotationNumber,
    required int version,
    required QuotationKind kind,
    required String title,
    required DateTime quotationDate,
    required QuotationStatus status,
    required Decimal grandTotal,
    DateTime? approvedAtUtc,
  }) = _ProjectQuotation;
}

/// A material bill row from `GET /material-bills?projectId=`.
@freezed
abstract class ProjectBill with _$ProjectBill {
  const factory ProjectBill({
    required String id,
    required String vendorName,
    required String billNumber,
    required DateTime billDate,
    required MaterialBillStatus status,
    required Decimal netAmount,
    required Decimal netAfterReturns,
    String? category,
  }) = _ProjectBill;
}

/// `SettlementDto`, from `GET /projects/{id}/settlements` or the live
/// `settlement-preview` (which has no [id] and is never saved).
@freezed
abstract class ProjectSettlement with _$ProjectSettlement {
  const factory ProjectSettlement({
    required String projectId,
    required int version,
    required SettlementStatus status,
    required DateTime settlementDate,
    required Decimal contractValue,
    required Decimal clientAdvances,
    required Decimal totalProjectCost,
    required Decimal priorSettlements,
    required Decimal netAmount,
    required SettlementDirection direction,
    required String rule,
    String? id,
    String? settlementNumber,
    DateTime? finalizedAtUtc,
  }) = _ProjectSettlement;
}
