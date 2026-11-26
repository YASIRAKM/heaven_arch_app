import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendor_cash_accounts_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/datasources/vendors_remote_data_source.dart';
import 'package:heavens_architecture/features/vendors/data/repositories/vendor_cash_accounts_repository_impl.dart';
import 'package:heavens_architecture/features/vendors/data/repositories/vendors_repository_impl.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendor_cash_accounts_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/archive_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/create_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_cash_accounts.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_payments.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendors.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/record_vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/update_vendor.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendors_providers.g.dart';

// Composition root of the vendors feature: data source → repository → use
// cases. The only place that names the concrete data classes.

@riverpod
VendorsRemoteDataSource vendorsRemoteDataSource(Ref ref) =>
    VendorsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
VendorsRepository vendorsRepository(Ref ref) =>
    VendorsRepositoryImpl(remote: ref.watch(vendorsRemoteDataSourceProvider));

@riverpod
GetVendors getVendors(Ref ref) =>
    GetVendors(ref.watch(vendorsRepositoryProvider));

@riverpod
GetVendor getVendor(Ref ref) => GetVendor(ref.watch(vendorsRepositoryProvider));

@riverpod
CreateVendor createVendor(Ref ref) =>
    CreateVendor(ref.watch(vendorsRepositoryProvider));

@riverpod
UpdateVendor updateVendor(Ref ref) =>
    UpdateVendor(ref.watch(vendorsRepositoryProvider));

@riverpod
ArchiveVendor archiveVendor(Ref ref) =>
    ArchiveVendor(ref.watch(vendorsRepositoryProvider));

@riverpod
GetVendorLedger getVendorLedger(Ref ref) =>
    GetVendorLedger(ref.watch(vendorsRepositoryProvider));

@riverpod
GetVendorPayments getVendorPayments(Ref ref) =>
    GetVendorPayments(ref.watch(vendorsRepositoryProvider));

@riverpod
RecordVendorPayment recordVendorPayment(Ref ref) =>
    RecordVendorPayment(ref.watch(vendorsRepositoryProvider));

@riverpod
VendorCashAccountsRemoteDataSource vendorCashAccountsRemoteDataSource(
  Ref ref,
) => VendorCashAccountsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
VendorCashAccountsRepository vendorCashAccountsRepository(Ref ref) =>
    VendorCashAccountsRepositoryImpl(
      remote: ref.watch(vendorCashAccountsRemoteDataSourceProvider),
    );

@riverpod
GetVendorCashAccounts getVendorCashAccounts(Ref ref) =>
    GetVendorCashAccounts(ref.watch(vendorCashAccountsRepositoryProvider));
