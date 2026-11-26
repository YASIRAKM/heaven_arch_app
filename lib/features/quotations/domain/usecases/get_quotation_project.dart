import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Reads the project a quotation belongs to, so the screens know whether it
/// is closed. Takes the project id.
final class GetQuotationProject implements UseCase<QuotationProject, String> {
  const GetQuotationProject(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<QuotationProject> call(String projectId) =>
      _repository.getProject(projectId);
}
