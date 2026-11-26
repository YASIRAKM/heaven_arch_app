import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/vendor_draft_validation.dart';

@immutable
final class UpdateVendorParams {
  const UpdateVendorParams({required this.vendorId, required this.draft});

  final String vendorId;
  final VendorDraft draft;
}

/// Edits a vendor. An archived vendor fails with `INVALID_STATE`.
///
/// A changed opening balance or date makes the server reverse the old
/// opening entry and post a corrected one (`VendorService.UpdateAsync`); an
/// unchanged pair posts nothing. A null date keeps the current one.
final class UpdateVendor implements UseCase<Vendor, UpdateVendorParams> {
  const UpdateVendor(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<Vendor> call(UpdateVendorParams params) async {
    final violation = openingBalanceViolation(params.draft);
    if (violation != null) return Left(violation);
    return _repository.updateVendor(params.vendorId, params.draft);
  }
}
