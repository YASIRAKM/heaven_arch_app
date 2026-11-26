import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';

/// Choices for the vendor and project fields of a bill. Reads the first page
/// of `/vendors` and `/projects` at the maximum page size (200).
abstract interface class MaterialLookupRepository {
  FutureEither<List<VendorOption>> getVendors();

  FutureEither<List<ProjectOption>> getProjects();
}
