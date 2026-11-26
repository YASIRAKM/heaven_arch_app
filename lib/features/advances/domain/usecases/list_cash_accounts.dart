import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// `GET /cash-accounts` (Owner, Admin): accounts to receive into or pay
/// from.
final class ListCashAccounts
    implements UseCase<List<CashAccountOption>, NoParams> {
  const ListCashAccounts(this._repository);

  final CashAccountsRepository _repository;

  @override
  FutureEither<List<CashAccountOption>> call(NoParams params) =>
      _repository.listCashAccounts();
}
