import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/domain/cashbook_rules.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

/// Input for [UpdateCashAccount].
@immutable
final class UpdateCashAccountParams {
  const UpdateCashAccountParams({required this.accountId, required this.draft});

  final String accountId;
  final CashAccountDraft draft;

  @override
  bool operator ==(Object other) =>
      other is UpdateCashAccountParams &&
      other.accountId == accountId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(accountId, draft);
}

/// `PUT /cash-accounts/{accountId}` (Owner, Admin).
final class UpdateCashAccount
    implements UseCase<CashAccount, UpdateCashAccountParams> {
  const UpdateCashAccount(this._repository);

  final CashAccountsRepository _repository;

  @override
  FutureEither<CashAccount> call(UpdateCashAccountParams params) async {
    final invalid = CashbookRules.account(params.draft);
    if (invalid != null) return Left(invalid);
    return _repository.updateAccount(
      accountId: params.accountId,
      draft: params.draft,
    );
  }
}
