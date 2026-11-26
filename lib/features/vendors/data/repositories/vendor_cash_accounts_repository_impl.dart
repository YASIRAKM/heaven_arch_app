import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendor_cash_accounts_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';

final class VendorCashAccountsRepositoryImpl
    implements VendorCashAccountsRepository {
  const VendorCashAccountsRepositoryImpl({
    required VendorCashAccountsRemoteDataSource remote,
  }) : _remote = remote;

  final VendorCashAccountsRemoteDataSource _remote;

  @override
  FutureEither<List<VendorCashAccount>> getCashAccounts() => guard(
    () async => [
      for (final account in await _remote.getCashAccounts()) account.toEntity(),
    ],
  );
}
