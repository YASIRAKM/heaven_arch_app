import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/cashbook/data/datasources/cashbook_remote_data_source.dart';
import 'package:heavens_architecture/features/cashbook/data/repositories/cashbook_repositories_impl.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/add_manual_cash_entry.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/create_cash_account.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/get_cash_accounts.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/get_cashbook.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/reconcile_cash_entries.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/transfer_cash.dart';
import 'package:heavens_architecture/features/cashbook/domain/usecases/update_cash_account.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cashbook_providers.g.dart';

// Composition root of the cashbook feature: data source → repositories →
// use cases. The only place that names concrete data classes.

@riverpod
CashbookRemoteDataSource cashbookRemoteDataSource(Ref ref) =>
    CashbookRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
CashAccountsRepository cashbookAccountsRepository(Ref ref) =>
    CashAccountsRepositoryImpl(ref.watch(cashbookRemoteDataSourceProvider));

@riverpod
CashbookRepository cashbookRepository(Ref ref) =>
    CashbookRepositoryImpl(ref.watch(cashbookRemoteDataSourceProvider));

@riverpod
GetCashAccounts getCashAccounts(Ref ref) =>
    GetCashAccounts(ref.watch(cashbookAccountsRepositoryProvider));

@riverpod
CreateCashAccount createCashAccount(Ref ref) =>
    CreateCashAccount(ref.watch(cashbookAccountsRepositoryProvider));

@riverpod
UpdateCashAccount updateCashAccount(Ref ref) =>
    UpdateCashAccount(ref.watch(cashbookAccountsRepositoryProvider));

@riverpod
GetCashbook getCashbook(Ref ref) =>
    GetCashbook(ref.watch(cashbookRepositoryProvider));

@riverpod
AddManualCashEntry addManualCashEntry(Ref ref) =>
    AddManualCashEntry(ref.watch(cashbookRepositoryProvider));

@riverpod
TransferCash transferCash(Ref ref) =>
    TransferCash(ref.watch(cashbookRepositoryProvider));

@riverpod
ReconcileCashEntries reconcileCashEntries(Ref ref) =>
    ReconcileCashEntries(ref.watch(cashbookRepositoryProvider));
