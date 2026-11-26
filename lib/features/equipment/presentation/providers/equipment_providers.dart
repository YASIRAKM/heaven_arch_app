import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/data/datasources/equipment_remote_data_source.dart';
import 'package:heavens_architecture/features/equipment/data/repositories/equipment_lookup_repository_impl.dart';
import 'package:heavens_architecture/features/equipment/data/repositories/equipment_repository_impl.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_lookup_repository.dart';
import 'package:heavens_architecture/features/equipment/domain/repositories/equipment_repository.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/correct_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/create_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_asset_expenses.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_cash_account_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_project_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_vehicle_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_equipment_vendor_options.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_month_to_date_overheads.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/void_asset_expense.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'equipment_providers.g.dart';

// Composition root for the equipment feature: data source -> repository ->
// use cases. Every provider exposes an abstraction or a use case.

@riverpod
EquipmentRemoteDataSource equipmentRemoteDataSource(Ref ref) =>
    EquipmentRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
EquipmentLookupRemoteDataSource equipmentLookupRemoteDataSource(Ref ref) =>
    EquipmentLookupRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
EquipmentRepository equipmentRepository(Ref ref) =>
    EquipmentRepositoryImpl(ref.watch(equipmentRemoteDataSourceProvider));

@riverpod
EquipmentLookupRepository equipmentLookupRepository(Ref ref) =>
    EquipmentLookupRepositoryImpl(
      ref.watch(equipmentLookupRemoteDataSourceProvider),
    );

@riverpod
GetAssetExpenses getAssetExpenses(Ref ref) =>
    GetAssetExpenses(ref.watch(equipmentRepositoryProvider));

@riverpod
GetAssetExpense getAssetExpense(Ref ref) =>
    GetAssetExpense(ref.watch(equipmentRepositoryProvider));

@riverpod
CreateAssetExpense createAssetExpense(Ref ref) =>
    CreateAssetExpense(ref.watch(equipmentRepositoryProvider));

@riverpod
CorrectAssetExpense correctAssetExpense(Ref ref) =>
    CorrectAssetExpense(ref.watch(equipmentRepositoryProvider));

@riverpod
VoidAssetExpense voidAssetExpense(Ref ref) =>
    VoidAssetExpense(ref.watch(equipmentRepositoryProvider));

@riverpod
GetMonthToDateOverheads getMonthToDateOverheads(Ref ref) =>
    GetMonthToDateOverheads(ref.watch(equipmentRepositoryProvider));

@riverpod
GetEquipmentProjectOptions getEquipmentProjectOptions(Ref ref) =>
    GetEquipmentProjectOptions(ref.watch(equipmentLookupRepositoryProvider));

@riverpod
GetEquipmentVehicleOptions getEquipmentVehicleOptions(Ref ref) =>
    GetEquipmentVehicleOptions(ref.watch(equipmentLookupRepositoryProvider));

@riverpod
GetEquipmentVendorOptions getEquipmentVendorOptions(Ref ref) =>
    GetEquipmentVendorOptions(ref.watch(equipmentLookupRepositoryProvider));

@riverpod
GetEquipmentCashAccountOptions getEquipmentCashAccountOptions(Ref ref) =>
    GetEquipmentCashAccountOptions(
      ref.watch(equipmentLookupRepositoryProvider),
    );
