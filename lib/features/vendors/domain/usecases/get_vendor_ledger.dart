import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_ledger_period.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

@immutable
final class GetVendorLedgerParams {
  const GetVendorLedgerParams({
    required this.vendorId,
    this.period = const VendorLedgerPeriod(),
  });

  final String vendorId;
  final VendorLedgerPeriod period;
}

/// A vendor statement for a period.
///
/// Mirrors the API's one check (`from` on or before `to`) so an impossible
/// period fails fast with the same field error; the server still decides.
final class GetVendorLedger
    implements UseCase<VendorLedger, GetVendorLedgerParams> {
  const GetVendorLedger(this._repository);

  static const periodMessage = "'from' must be on or before 'to'.";

  final VendorsRepository _repository;

  @override
  FutureEither<VendorLedger> call(GetVendorLedgerParams params) async {
    if (!params.period.isValid) {
      return const Left(
        Failure.validation(
          message: periodMessage,
          fields: {
            'from': [periodMessage],
          },
        ),
      );
    }
    return _repository.getVendorLedger(params.vendorId, params.period);
  }
}
