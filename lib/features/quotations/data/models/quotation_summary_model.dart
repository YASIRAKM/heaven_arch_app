import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';

part 'quotation_summary_model.freezed.dart';
part 'quotation_summary_model.g.dart';

/// Wire shape of `QuotationSummaryDto`.
@freezed
abstract class QuotationSummaryModel with _$QuotationSummaryModel {
  const factory QuotationSummaryModel({
    required String id,
    required String quotationNumber,
    required int version,
    @QuotationKindConverter() required QuotationKind kind,
    required String title,
    @DateOnlyConverter() required DateTime quotationDate,
    @QuotationStatusConverter() required QuotationStatus status,
    @DecimalConverter() required Decimal grandTotal,
    @NullableUtcDateTimeConverter() required DateTime? approvedAtUtc,
  }) = _QuotationSummaryModel;

  const QuotationSummaryModel._();

  factory QuotationSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationSummaryModelFromJson(json);

  QuotationSummary toEntity() => QuotationSummary(
    id: id,
    quotationNumber: quotationNumber,
    version: version,
    kind: kind,
    title: title,
    quotationDate: quotationDate,
    status: status,
    grandTotal: grandTotal,
    approvedAtUtc: approvedAtUtc,
  );
}
