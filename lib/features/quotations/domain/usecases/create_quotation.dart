import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Creates a Draft quotation under a project.
final class CreateQuotation
    implements UseCase<Quotation, CreateQuotationParams> {
  const CreateQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(CreateQuotationParams params) =>
      _repository.createQuotation(params.projectId, params.draft);
}

@immutable
final class CreateQuotationParams {
  const CreateQuotationParams({required this.projectId, required this.draft});

  final String projectId;
  final QuotationDraft draft;

  @override
  bool operator ==(Object other) =>
      other is CreateQuotationParams &&
      other.projectId == projectId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(projectId, draft);
}
