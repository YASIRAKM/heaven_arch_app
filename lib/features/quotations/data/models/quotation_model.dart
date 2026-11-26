import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_phase_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';

part 'quotation_model.freezed.dart';
part 'quotation_model.g.dart';

/// Wire shape of `QuotationDto`.
@freezed
abstract class QuotationModel with _$QuotationModel {
  const factory QuotationModel({
    required String id,
    required String projectId,
    required String projectName,
    required String quotationNumber,
    required int version,
    required String rootQuotationId,
    required String? previousVersionId,
    @QuotationKindConverter() required QuotationKind kind,
    required String title,
    @DateOnlyConverter() required DateTime quotationDate,
    @NullableDateOnlyConverter() required DateTime? validUntil,
    @QuotationStatusConverter() required QuotationStatus status,
    @DecimalConverter() required Decimal constructionLaborSubtotal,
    @DecimalConverter() required Decimal constructionMaterialSubtotal,
    @DecimalConverter() required Decimal designFees,
    @DecimalConverter() required Decimal totalLabor,
    @DecimalConverter() required Decimal totalMaterialsAndDesign,
    @DecimalConverter() required Decimal grandTotal,
    required String? notes,
    @NullableUtcDateTimeConverter() required DateTime? submittedAtUtc,
    required String? approvedByUserId,
    @NullableUtcDateTimeConverter() required DateTime? approvedAtUtc,
    @NullableUtcDateTimeConverter() required DateTime? rejectedAtUtc,
    required String? rejectReason,
    required List<QuotationPhaseModel> phases,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
    @UtcDateTimeConverter() required DateTime updatedAtUtc,
  }) = _QuotationModel;

  const QuotationModel._();

  factory QuotationModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationModelFromJson(json);

  Quotation toEntity() => Quotation(
    id: id,
    projectId: projectId,
    projectName: projectName,
    quotationNumber: quotationNumber,
    version: version,
    rootQuotationId: rootQuotationId,
    previousVersionId: previousVersionId,
    kind: kind,
    title: title,
    quotationDate: quotationDate,
    validUntil: validUntil,
    status: status,
    constructionLaborSubtotal: constructionLaborSubtotal,
    constructionMaterialSubtotal: constructionMaterialSubtotal,
    designFees: designFees,
    totalLabor: totalLabor,
    totalMaterialsAndDesign: totalMaterialsAndDesign,
    grandTotal: grandTotal,
    notes: notes,
    submittedAtUtc: submittedAtUtc,
    approvedByUserId: approvedByUserId,
    approvedAtUtc: approvedAtUtc,
    rejectedAtUtc: rejectedAtUtc,
    rejectReason: rejectReason,
    phases: [for (final phase in phases) phase.toEntity()],
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
