import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

/// Payments made to a vendor, newest first as the server orders them.
final class GetVendorPayments implements UseCase<List<VendorPayment>, String> {
  const GetVendorPayments(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<List<VendorPayment>> call(String params) =>
      _repository.getVendorPayments(params);
}
