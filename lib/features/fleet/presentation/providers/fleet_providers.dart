import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/data/datasources/fleet_remote_data_source.dart';
import 'package:heavens_architecture/features/fleet/data/repositories/fleet_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/fleet/data/repositories/fleet_repository_impl.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_lookup_repository.dart';
import 'package:heavens_architecture/features/fleet/domain/repositories/fleet_repository.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/correct_vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/create_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_cash_account_options.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_project_options.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_fleet_report.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicle_ledger.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/get_vehicles.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/record_vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/update_vehicle.dart';
import 'package:heavens_architecture/features/fleet/domain/usecases/void_vehicle_transaction.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fleet_providers.g.dart';

// Composition root for the fleet feature: data source -> repository -> use
// cases. Every provider exposes an abstraction or a use case.

@riverpod
FleetRemoteDataSource fleetRemoteDataSource(Ref ref) =>
    FleetRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
FleetLookupRemoteDataSource fleetLookupRemoteDataSource(Ref ref) =>
    FleetLookupRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
FleetRepository fleetRepository(Ref ref) =>
    FleetRepositoryImpl(ref.watch(fleetRemoteDataSourceProvider));

@riverpod
FleetLookupRepository fleetLookupRepository(Ref ref) =>
    FleetLookupRepositoryImpl(ref.watch(fleetLookupRemoteDataSourceProvider));

@riverpod
GetVehicles getVehicles(Ref ref) =>
    GetVehicles(ref.watch(fleetRepositoryProvider));

@riverpod
GetVehicle getVehicle(Ref ref) =>
    GetVehicle(ref.watch(fleetRepositoryProvider));

@riverpod
CreateVehicle createVehicle(Ref ref) =>
    CreateVehicle(ref.watch(fleetRepositoryProvider));

@riverpod
UpdateVehicle updateVehicle(Ref ref) =>
    UpdateVehicle(ref.watch(fleetRepositoryProvider));

@riverpod
GetVehicleLedger getVehicleLedger(Ref ref) =>
    GetVehicleLedger(ref.watch(fleetRepositoryProvider));

@riverpod
GetFleetReport getFleetReport(Ref ref) =>
    GetFleetReport(ref.watch(fleetRepositoryProvider));

@riverpod
RecordVehicleTransaction recordVehicleTransaction(Ref ref) =>
    RecordVehicleTransaction(ref.watch(fleetRepositoryProvider));

@riverpod
CorrectVehicleTransaction correctVehicleTransaction(Ref ref) =>
    CorrectVehicleTransaction(ref.watch(fleetRepositoryProvider));

@riverpod
VoidVehicleTransaction voidVehicleTransaction(Ref ref) =>
    VoidVehicleTransaction(ref.watch(fleetRepositoryProvider));

@riverpod
GetFleetProjectOptions getFleetProjectOptions(Ref ref) =>
    GetFleetProjectOptions(ref.watch(fleetLookupRepositoryProvider));

@riverpod
GetFleetCashAccountOptions getFleetCashAccountOptions(Ref ref) =>
    GetFleetCashAccountOptions(ref.watch(fleetLookupRepositoryProvider));
