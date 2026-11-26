import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';

/// Choices for the equipment and overhead forms.
abstract interface class EquipmentLookupRepository {
  /// `GET /projects` (any member; assigned projects only for supervisors).
  FutureEither<List<EquipmentLookupOption>> getProjectOptions();

  /// `GET /vehicles` (Owner and Administrator).
  FutureEither<List<EquipmentLookupOption>> getVehicleOptions();

  /// `GET /vendors` (any member).
  FutureEither<List<EquipmentLookupOption>> getVendorOptions();

  /// `GET /cash-accounts` (Owner and Administrator), active accounts only.
  FutureEither<List<EquipmentLookupOption>> getCashAccountOptions();
}
