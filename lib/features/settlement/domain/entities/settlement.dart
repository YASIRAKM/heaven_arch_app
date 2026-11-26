import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'settlement.freezed.dart';

/// A project's final settlement snapshot, or the live preview when [id] is
/// null (`SettlementDto`, all fields). Every figure is calculated by the
/// server (`SettlementCalculator`, [rule]); the app shows them and never
/// recalculates them. The status enums come from the projects domain.
@freezed
abstract class Settlement with _$Settlement {
  const factory Settlement({
    required String projectId,
    required String projectName,
    required String clientName,
    required int version,
    required SettlementStatus status,
    required DateTime settlementDate,
    required Decimal approvedQuotations,
    required Decimal approvedVariations,
    required Decimal contractValue,
    required Decimal clientAdvances,
    required Decimal materialCostNet,
    required Decimal laborAllocated,
    required Decimal siteExpenses,
    required Decimal vehicleCosts,
    required Decimal totalProjectCost,
    required Decimal priorSettlements,
    required Decimal netAmount,
    required SettlementDirection direction,
    required Decimal projectMargin,
    required String rule,
    required List<SettlementQuotation> quotations,
    String? id,
    String? settlementNumber,
    String? notes,
    String? certificateAttachmentId,
    String? certificateUrl,
    String? finalizedByUserId,
    DateTime? finalizedAtUtc,
    DateTime? createdAtUtc,
  }) = _Settlement;

  const Settlement._();

  /// The live calculation, never saved.
  bool get isPreview => id == null;
}

/// An approved quotation or variation in a settlement
/// (`QuotationSummaryDto`).
@freezed
abstract class SettlementQuotation with _$SettlementQuotation {
  const factory SettlementQuotation({
    required String id,
    required String quotationNumber,
    required int version,
    required QuotationKind kind,
    required String title,
    required DateTime quotationDate,
    required QuotationStatus status,
    required Decimal grandTotal,
    DateTime? approvedAtUtc,
  }) = _SettlementQuotation;
}

/// `CreateSettlementRequest`: a null [settlementDate] lets the server use
/// today.
@freezed
abstract class CreateSettlementDraft with _$CreateSettlementDraft {
  const factory CreateSettlementDraft({
    DateTime? settlementDate,
    String? notes,
  }) = _CreateSettlementDraft;
}
