import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Replaces a Draft quotation's content. The server recalculates totals.
final class UpdateQuotation
    implements UseCase<Quotation, UpdateQuotationParams> {
  const UpdateQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(UpdateQuotationParams params) =>
      _repository.updateQuotation(params.quotationId, params.draft);
}

@immutable
final class UpdateQuotationParams {
  const UpdateQuotationParams({required this.quotationId, required this.draft});

  final String quotationId;
  final QuotationDraft draft;

  @override
  bool operator ==(Object other) =>
      other is UpdateQuotationParams &&
      other.quotationId == quotationId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(quotationId, draft);
}
