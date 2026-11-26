import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Reads one quotation version with phases and totals. Takes its id.
final class GetQuotation implements UseCase<Quotation, String> {
  const GetQuotation(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<Quotation> call(String quotationId) =>
      _repository.getQuotation(quotationId);
}
