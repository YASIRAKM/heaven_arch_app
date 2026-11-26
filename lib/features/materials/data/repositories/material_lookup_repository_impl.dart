import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_lookup_repository.dart';

final class MaterialLookupRepositoryImpl implements MaterialLookupRepository {
  const MaterialLookupRepositoryImpl(this._remote);

  final MaterialLookupRemoteDataSource _remote;

  @override
  FutureEither<List<VendorOption>> getVendors() => guard(
    () async => [for (final m in await _remote.getVendors()) m.toEntity()],
  );

  @override
  FutureEither<List<ProjectOption>> getProjects() => guard(
    () async => [for (final m in await _remote.getProjects()) m.toEntity()],
  );
}
