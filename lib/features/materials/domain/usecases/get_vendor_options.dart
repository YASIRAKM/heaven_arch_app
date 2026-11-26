import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_lookup_repository.dart';

/// Vendors to choose on a bill.
final class GetVendorOptions implements UseCase<List<VendorOption>, NoParams> {
  const GetVendorOptions(this.repository);

  final MaterialLookupRepository repository;

  @override
  FutureEither<List<VendorOption>> call(NoParams params) =>
      repository.getVendors();
}
