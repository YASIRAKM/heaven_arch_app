import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

/// One vendor by id.
final class GetVendor implements UseCase<Vendor, String> {
  const GetVendor(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<Vendor> call(String params) => _repository.getVendor(params);
}
