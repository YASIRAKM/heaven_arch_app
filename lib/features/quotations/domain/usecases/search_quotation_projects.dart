import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Finds projects a quotation can belong to. The server limits Site
/// Supervisors and Viewers to their assigned projects.
final class SearchQuotationProjects
    implements UseCase<Paged<QuotationProject>, PageRequest> {
  const SearchQuotationProjects(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Paged<QuotationProject>> call(PageRequest page) =>
      _repository.searchProjects(page);
}
