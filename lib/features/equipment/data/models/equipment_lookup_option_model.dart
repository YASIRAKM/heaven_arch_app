import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_wire.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';

/// Reads the fields the equipment forms need from `ProjectDto`,
/// `VehicleDto`, `VendorDto` and `CashAccountDto`.
abstract final class EquipmentLookupOptionModel {
  static EquipmentLookupOption project(Json json) => EquipmentLookupOption(
    id: EquipmentWire.string(json, 'id'),
    name: EquipmentWire.string(json, 'name'),
    detail: EquipmentWire.optionalString(json, 'clientName'),
  );

  static EquipmentLookupOption vehicle(Json json) => EquipmentLookupOption(
    id: EquipmentWire.string(json, 'id'),
    name: EquipmentWire.string(json, 'name'),
    detail: EquipmentWire.optionalString(json, 'registrationNumber'),
  );

  static EquipmentLookupOption vendor(Json json) => EquipmentLookupOption(
    id: EquipmentWire.string(json, 'id'),
    name: EquipmentWire.string(json, 'name'),
    detail: EquipmentWire.optionalString(json, 'category'),
  );

  static EquipmentLookupOption cashAccount(Json json) => EquipmentLookupOption(
    id: EquipmentWire.string(json, 'id'),
    name: EquipmentWire.string(json, 'name'),
    detail: EquipmentWire.optionalString(json, 'type'),
  );

  /// Inactive accounts cannot take postings
  /// (`BusinessContext.ResolveAccountAsync`).
  static bool isActiveAccount(Json json) => json['isActive'] != false;
}
