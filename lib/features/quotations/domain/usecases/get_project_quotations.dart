import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Lists every quotation version of one project. Takes the project id.
final class GetProjectQuotations
    implements UseCase<List<QuotationSummary>, String> {
  const GetProjectQuotations(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<List<QuotationSummary>> call(String projectId) =>
      _repository.getProjectQuotations(projectId);
}
