import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';
import 'package:heavens_architecture/features/vendors/domain/usecases/vendor_draft_validation.dart';

/// Adds a vendor. A duplicate active name fails with `DUPLICATE_RECORD`.
/// A non-zero opening balance is posted to the vendor ledger by the server,
/// dated [VendorDraft.openingBalanceDate] or the business's today.
final class CreateVendor implements UseCase<Vendor, VendorDraft> {
  const CreateVendor(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<Vendor> call(VendorDraft params) async {
    final violation = openingBalanceViolation(params);
    if (violation != null) return Left(violation);
    return _repository.createVendor(params);
  }
}
