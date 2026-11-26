import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';

/// Lists the editable starting templates.
final class GetQuotationTemplates
    implements UseCase<List<QuotationTemplate>, NoParams> {
  const GetQuotationTemplates(this._repository);

  final QuotationsRepository _repository;

  @override
  FutureEither<List<QuotationTemplate>> call(NoParams params) =>
      _repository.getTemplates();
}
