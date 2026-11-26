import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';

part 'quotation_summary.freezed.dart';

/// A row of a project's quotation list (API `QuotationSummaryDto`). Every
/// version of one quotation shares its [quotationNumber].
@freezed
abstract class QuotationSummary with _$QuotationSummary {
  const factory QuotationSummary({
    required String id,
    required String quotationNumber,
    required int version,
    required QuotationKind kind,
    required String title,
    required DateTime quotationDate,
    required QuotationStatus status,
    required Decimal grandTotal,
    required DateTime? approvedAtUtc,
  }) = _QuotationSummary;
}
