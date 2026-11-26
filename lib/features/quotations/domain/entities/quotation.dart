import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';

part 'quotation.freezed.dart';

/// One quotation version with phases and server totals (API `QuotationDto`).
///
/// Dates are date-only `DateTime.utc` values; `*Utc` fields stay in UTC.
@freezed
abstract class Quotation with _$Quotation {
  const factory Quotation({
    required String id,
    required String projectId,
    required String projectName,
    required String quotationNumber,
    required int version,
    required String rootQuotationId,
    required String? previousVersionId,
    required QuotationKind kind,
    required String title,
    required DateTime quotationDate,
    required DateTime? validUntil,
    required QuotationStatus status,
    required Decimal constructionLaborSubtotal,
    required Decimal constructionMaterialSubtotal,
    required Decimal designFees,
    required Decimal totalLabor,
    required Decimal totalMaterialsAndDesign,
    required Decimal grandTotal,
    required String? notes,
    required DateTime? submittedAtUtc,
    required String? approvedByUserId,
    required DateTime? approvedAtUtc,
    required DateTime? rejectedAtUtc,
    required String? rejectReason,
    required List<QuotationPhase> phases,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
  }) = _Quotation;
}
