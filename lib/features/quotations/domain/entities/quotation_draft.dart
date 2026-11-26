import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';

part 'quotation_draft.freezed.dart';

/// The body of a create or draft edit (API `QuotationRequest`).
///
/// Leave [phases] empty and set [useDefaultTemplate] to let the server start
/// from its sample template. Totals are never sent; the server computes them.
@freezed
abstract class QuotationDraft with _$QuotationDraft {
  const factory QuotationDraft({
    required QuotationKind kind,
    required String title,
    required DateTime quotationDate,
    required List<QuotationPhaseDraft> phases,
    DateTime? validUntil,
    String? notes,
    @Default(false) bool useDefaultTemplate,
  }) = _QuotationDraft;
}
