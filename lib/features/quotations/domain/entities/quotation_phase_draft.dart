import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';

part 'quotation_phase_draft.freezed.dart';

/// One phase as the user enters it (API `QuotationPhaseRequest`).
@freezed
abstract class QuotationPhaseDraft with _$QuotationPhaseDraft {
  const factory QuotationPhaseDraft({
    required String name,
    required QuotationPhaseKind kind,
    required int sortOrder,
    required List<QuotationLineDraft> lines,
  }) = _QuotationPhaseDraft;
}
