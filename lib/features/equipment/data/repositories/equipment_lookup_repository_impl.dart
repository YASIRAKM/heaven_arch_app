import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';

final class EquipmentLookupRepositoryImpl implements EquipmentLookupRepository {
  const EquipmentLookupRepositoryImpl(this._remote);

  final EquipmentLookupRemoteDataSource _remote;

  @override
  FutureEither<List<EquipmentLookupOption>> getProjectOptions() =>
      guard(_remote.getProjectOptions);

  @override
  FutureEither<List<EquipmentLookupOption>> getVehicleOptions() =>
      guard(_remote.getVehicleOptions);

  @override
  FutureEither<List<EquipmentLookupOption>> getVendorOptions() =>
      guard(_remote.getVendorOptions);

  @override
  FutureEither<List<EquipmentLookupOption>> getCashAccountOptions() =>
      guard(_remote.getCashAccountOptions);
}
