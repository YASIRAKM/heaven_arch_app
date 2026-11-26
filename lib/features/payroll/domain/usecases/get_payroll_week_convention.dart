import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';

/// Reads the business's first day of the payroll week (`GET /business`).
final class GetPayrollWeekConvention
    implements UseCase<PayrollWeekDay, NoParams> {
  const GetPayrollWeekConvention(this._repository);

  final PayrollLookupRepository _repository;

  @override
  FutureEither<PayrollWeekDay> call(NoParams params) =>
      _repository.getWeekStartsOn();
}
