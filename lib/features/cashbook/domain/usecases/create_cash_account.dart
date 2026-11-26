import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// `POST /cash-accounts` (Owner, Admin). A duplicate name answers
/// `DUPLICATE_RECORD`; a default account clears the previous default.
final class CreateCashAccount
    implements UseCase<CashAccount, CashAccountDraft> {
  const CreateCashAccount(this._repository);

  final CashAccountsRepository _repository;

  @override
  FutureEither<CashAccount> call(CashAccountDraft params) async {
    final invalid = CashbookRules.account(params);
    if (invalid != null) return Left(invalid);
    return _repository.createAccount(params);
  }
}
