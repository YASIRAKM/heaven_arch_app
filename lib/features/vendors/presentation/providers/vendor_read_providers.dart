import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/sync/ledger_revision.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/get_vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';
import 'package:heavens_architecture/features/vendors/presentation/providers/vendors_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendor_read_providers.g.dart';

// Every read opts out of automatic retry (`noAutoRetry`); a failed vendors
// read is shown with a retry button instead.

/// Unwraps a use case result into a provider value. The [Failure] becomes the
/// provider's error so screens can map it with the shared failure messages.
T valueOrThrow<T>(Either<Failure, T> result) => result.fold(
  (failure) => Error.throwWithStackTrace(failure, StackTrace.current),
  (value) => value,
);

@Riverpod(retry: noAutoRetry)
Future<Vendor> vendorDetail(Ref ref, String vendorId) async {
  ref.watch(ledgerRevisionProvider);
  return valueOrThrow(await ref.watch(getVendorProvider).call(vendorId));
}

/// Owner and Administrator only (`ManageOperations`).
@Riverpod(retry: noAutoRetry)
Future<VendorLedger> vendorLedger(
  Ref ref,
  String vendorId,
  VendorLedgerPeriod period,
) async {
  ref.watch(ledgerRevisionProvider);
  return valueOrThrow(
    await ref
        .watch(getVendorLedgerProvider)
        .call(GetVendorLedgerParams(vendorId: vendorId, period: period)),
  );
}

/// Whether [vendorId]'s opening balance was already corrected in a way the
/// server cannot reverse again (see [hasUnreversibleOpeningCorrection]).
/// Read from the all-dates statement when Edit vendor opens, so Owner and
/// Administrator only, the same roles that can edit.
@Riverpod(retry: noAutoRetry)
Future<bool> vendorOpeningAlreadyCorrected(Ref ref, String vendorId) async {
  final ledger = await ref.watch(
    vendorLedgerProvider(vendorId, const VendorLedgerPeriod()).future,
  );
  return hasUnreversibleOpeningCorrection(ledger.entries, vendorId: vendorId);
}

/// Owner and Administrator only (`ManageOperations`).
@Riverpod(retry: noAutoRetry)
Future<List<VendorPayment>> vendorPayments(Ref ref, String vendorId) async {
  ref.watch(ledgerRevisionProvider);
  return valueOrThrow(
    await ref.watch(getVendorPaymentsProvider).call(vendorId),
  );
}

/// Active accounts a vendor can be paid from (Owner and Administrator).
/// Read when the payment form opens, never on page load.
@Riverpod(retry: noAutoRetry)
Future<List<VendorCashAccount>> vendorCashAccounts(Ref ref) async =>
    valueOrThrow(
      await ref.watch(getVendorCashAccountsProvider).call(const NoParams()),
    );
