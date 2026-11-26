import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';

/// Reads the fields the fleet forms need from `ProjectDto` and
/// `CashAccountDto`.
abstract final class FleetLookupOptionModel {
  static FleetLookupOption project(Json json) => FleetLookupOption(
    id: FleetWire.string(json, 'id'),
    name: FleetWire.string(json, 'name'),
    detail: FleetWire.optionalString(json, 'clientName'),
  );

  static FleetLookupOption cashAccount(Json json) => FleetLookupOption(
    id: FleetWire.string(json, 'id'),
    name: FleetWire.string(json, 'name'),
    detail: FleetWire.optionalString(json, 'type'),
  );

  /// Inactive accounts cannot take postings (`BusinessContext
  /// .ResolveAccountAsync`), so they are not offered.
  static bool isActiveAccount(Json json) => json['isActive'] != false;
}
