import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Submits a Draft for review. Takes the quotation id.
final class SubmitQuotation implements UseCase<Quotation, String> {
  const SubmitQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(String quotationId) =>
      _repository.submitQuotation(quotationId);
}
