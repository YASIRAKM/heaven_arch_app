import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';

/// Lists the accounts a payment can be paid from (`GET /cash-accounts`).
final class ListPayrollCashAccounts
    implements UseCase<List<PayrollCashAccount>, NoParams> {
  const ListPayrollCashAccounts(this._repository);

  final PayrollLookupRepository _repository;

  @override
  FutureEither<List<PayrollCashAccount>> call(NoParams params) =>
      _repository.listCashAccounts();
}
