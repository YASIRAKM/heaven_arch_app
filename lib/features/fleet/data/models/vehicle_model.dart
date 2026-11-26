import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle.dart';

/// Wire form of `VehicleDto`.
final class VehicleModel {
  const VehicleModel({
    required this.id,
    required this.name,
    required this.registrationNumber,
    required this.ownership,
    required this.status,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.vehicleType,
    this.model,
    this.operatorEmployeeId,
    this.operatorName,
    this.notes,
  });

  factory VehicleModel.fromJson(Json json) => VehicleModel(
    id: FleetWire.string(json, 'id'),
    name: FleetWire.string(json, 'name'),
    vehicleType: FleetWire.optionalString(json, 'vehicleType'),
    registrationNumber: FleetWire.string(json, 'registrationNumber'),
    model: FleetWire.optionalString(json, 'model'),
    ownership: FleetWire.enumFromWire(
      json['ownership'],
      VehicleOwnership.values,
      VehicleOwnership.unknown,
    ),
    operatorEmployeeId: FleetWire.optionalString(json, 'operatorEmployeeId'),
    operatorName: FleetWire.optionalString(json, 'operatorName'),
    status: FleetWire.enumFromWire(
      json['status'],
      VehicleStatus.values,
      VehicleStatus.unknown,
    ),
    notes: FleetWire.optionalString(json, 'notes'),
    createdAtUtc: FleetWire.utc(json, 'createdAtUtc'),
    updatedAtUtc: FleetWire.utc(json, 'updatedAtUtc'),
  );

  final String id;
  final String name;
  final String? vehicleType;
  final String registrationNumber;
  final String? model;
  final VehicleOwnership ownership;
  final String? operatorEmployeeId;
  final String? operatorName;
  final VehicleStatus status;
  final String? notes;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  Json toJson() => {
    'id': id,
    'name': name,
    'vehicleType': vehicleType,
    'registrationNumber': registrationNumber,
    'model': model,
    'ownership': FleetWire.enumToWire(ownership),
    'operatorEmployeeId': operatorEmployeeId,
    'operatorName': operatorName,
    'status': FleetWire.enumToWire(status),
    'notes': notes,
    'createdAtUtc': const UtcDateTimeConverter().toJson(createdAtUtc),
    'updatedAtUtc': const UtcDateTimeConverter().toJson(updatedAtUtc),
  };

  Vehicle toEntity() => Vehicle(
    id: id,
    name: name,
    vehicleType: vehicleType,
    registrationNumber: registrationNumber,
    model: model,
    ownership: ownership,
    operatorEmployeeId: operatorEmployeeId,
    operatorName: operatorName,
    status: status,
    notes: notes,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
