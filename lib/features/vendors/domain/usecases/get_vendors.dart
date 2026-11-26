import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_list_query.dart';
import 'package:heavens_architecture/features/vendors/domain/repositories/vendors_repository.dart';

/// One page of the vendor directory.
final class GetVendors implements UseCase<Paged<Vendor>, VendorListQuery> {
  const GetVendors(this._repository);

  final VendorsRepository _repository;

  @override
  FutureEither<Paged<Vendor>> call(VendorListQuery params) =>
      _repository.getVendors(params);
}
