import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// `GET /cash-accounts` (Owner, Admin): every account with the server's
/// current balance, default first.
final class GetCashAccounts implements UseCase<List<CashAccount>, NoParams> {
  const GetCashAccounts(this._repository);

  final CashAccountsRepository _repository;

  @override
  FutureEither<List<CashAccount>> call(NoParams params) =>
      _repository.listAccounts();
}
