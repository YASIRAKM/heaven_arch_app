import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_line_request_model.dart';
import 'package:heavens_architecture/features/quotations/data/models/quotation_wire_enums.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';

part 'quotation_phase_request_model.freezed.dart';
part 'quotation_phase_request_model.g.dart';

/// Wire shape of `QuotationPhaseRequest`, also used by template phases.
@freezed
abstract class QuotationPhaseRequestModel with _$QuotationPhaseRequestModel {
  const factory QuotationPhaseRequestModel({
    required String name,
    @QuotationPhaseKindConverter() required QuotationPhaseKind kind,
    required int sortOrder,
    required List<QuotationLineRequestModel> lines,
  }) = _QuotationPhaseRequestModel;

  const QuotationPhaseRequestModel._();

  factory QuotationPhaseRequestModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationPhaseRequestModelFromJson(json);

  factory QuotationPhaseRequestModel.fromDraft(QuotationPhaseDraft draft) =>
      QuotationPhaseRequestModel(
        name: draft.name,
        kind: draft.kind,
        sortOrder: draft.sortOrder,
        lines: [
          for (final line in draft.lines)
            QuotationLineRequestModel.fromDraft(line),
        ],
      );

  QuotationPhaseDraft toDraft() => QuotationPhaseDraft(
    name: name,
    kind: kind,
    sortOrder: sortOrder,
    lines: [for (final line in lines) line.toDraft()],
  );
}
