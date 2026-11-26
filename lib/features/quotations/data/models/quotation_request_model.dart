import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/date_only_converter.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_phase_request_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';

part 'quotation_request_model.freezed.dart';
part 'quotation_request_model.g.dart';

/// Wire shape of `QuotationRequest` (create and draft edit). No totals are
/// sent; the server calculates them from the lines.
@freezed
abstract class QuotationRequestModel with _$QuotationRequestModel {
  const factory QuotationRequestModel({
    @QuotationKindConverter() required QuotationKind kind,
    required String title,
    @DateOnlyConverter() required DateTime quotationDate,
    @NullableDateOnlyConverter() required DateTime? validUntil,
    required String? notes,
    required List<QuotationPhaseRequestModel>? phases,
    required bool useDefaultTemplate,
  }) = _QuotationRequestModel;

  const QuotationRequestModel._();

  factory QuotationRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationRequestModelFromJson(json);

  /// Blank notes are sent as `null`. An empty phase list with the template
  /// flag set is sent as `null`, as the API example does.
  factory QuotationRequestModel.fromDraft(QuotationDraft draft) {
    final notes = draft.notes?.trim();
    final phases = draft.phases;
    return QuotationRequestModel(
      kind: draft.kind,
      title: draft.title.trim(),
      quotationDate: draft.quotationDate,
      validUntil: draft.validUntil,
      notes: notes == null || notes.isEmpty ? null : notes,
      phases: phases.isEmpty && draft.useDefaultTemplate
          ? null
          : [
              for (final phase in phases)
                QuotationPhaseRequestModel.fromDraft(phase),
            ],
      useDefaultTemplate: draft.useDefaultTemplate,
    );
  }
}
