import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/cashbook/data/datasources/cashbook_remote_data_source.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cash_account_model.dart';
import 'package:heavens_architecture/features/cashbook/data/models/cashbook_request_models.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';

final class CashAccountsRepositoryImpl implements CashAccountsRepository {
  const CashAccountsRepositoryImpl(this._remote);

  final CashbookRemoteDataSource _remote;

  @override
  FutureEither<List<CashAccount>> listAccounts() => guard(
    () async => [for (final m in await _remote.listAccounts()) m.toEntity()],
  );

  @override
  FutureEither<CashAccount> createAccount(CashAccountDraft draft) => guard(
    () async => (await _remote.createAccount(
      CashAccountRequestModel(draft),
    )).toEntity(),
  );

  @override
  FutureEither<CashAccount> updateAccount({
    required String accountId,
    required CashAccountDraft draft,
  }) => guard(
    () async => (await _remote.updateAccount(
      accountId,
      CashAccountRequestModel(draft),
    )).toEntity(),
  );
}

final class CashbookRepositoryImpl implements CashbookRepository {
  const CashbookRepositoryImpl(this._remote);

  final CashbookRemoteDataSource _remote;

  @override
  FutureEither<Cashbook> getCashbook(CashbookPeriod period) =>
      guard(() async => (await _remote.getCashbook(period)).toEntity());

  @override
  FutureEither<CashbookEntry> addManualEntry({
    required ManualCashEntryDraft draft,
    required IdempotencyKey key,
  }) => guard(
    () async => (await _remote.addManualEntry(
      ManualCashEntryRequestModel(draft),
      key,
    )).toEntity(),
  );

  @override
  FutureEither<List<CashbookEntry>> transfer({
    required CashTransferDraft draft,
    required IdempotencyKey key,
  }) => guard(
    () async => [
      for (final m in await _remote.transfer(
        CashTransferRequestModel(draft),
        key,
      ))
        m.toEntity(),
    ],
  );

  @override
  FutureEither<int> reconcile({
    required List<String> entryIds,
    required bool reconciled,
  }) => guard(
    () => _remote.reconcile(
      ReconcileRequestModel(entryIds: entryIds, reconciled: reconciled),
    ),
  );
}
