import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';

part 'vehicle.freezed.dart';

/// A vehicle in the register (`VehicleDto`).
@freezed
abstract class Vehicle with _$Vehicle {
  const factory Vehicle({
    required String id,
    required String name,
    required String registrationNumber,
    required VehicleOwnership ownership,
    required VehicleStatus status,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  }) = _Vehicle;
}
