import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Creates a new Draft version of a quotation. An approved version stays in
/// force until the revision is approved. Takes the source version's id.
final class ReviseQuotation implements UseCase<Quotation, String> {
  const ReviseQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(String quotationId) =>
      _repository.reviseQuotation(quotationId);
}
