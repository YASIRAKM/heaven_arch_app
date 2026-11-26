import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';

part 'fleet_params.freezed.dart';

/// `GET /vehicles` query.
@freezed
abstract class VehicleListQuery with _$VehicleListQuery {
  const factory VehicleListQuery({
    @Default(PageRequest()) PageRequest page,
    VehicleStatus? status,
  }) = _VehicleListQuery;
}

/// An optional date range. Null ends let the server apply its default (the
/// month to date, `DateRange.Resolve`).
@freezed
abstract class FleetPeriod with _$FleetPeriod {
  const factory FleetPeriod({DateTime? from, DateTime? to}) = _FleetPeriod;
}

/// `VehicleRequest`, for create and update.
@freezed
abstract class VehicleDraft with _$VehicleDraft {
  const factory VehicleDraft({
    required String name,
    required String registrationNumber,
    required VehicleOwnership ownership,
    required VehicleStatus status,
    String? vehicleType,
    String? model,
    String? operatorEmployeeId,
    String? operatorName,
    String? notes,
  }) = _VehicleDraft;
}

/// `VehicleTransactionRequest`.
@freezed
abstract class VehicleTransactionDraft with _$VehicleTransactionDraft {
  const factory VehicleTransactionDraft({
    /// Date only, `DateTime.utc(y, m, d)`.
    required DateTime transactionDate,
    required VehicleTransactionDirection direction,
    required VehicleTransactionCategory category,
    required Decimal amount,
    required PaymentMode mode,
    String? projectId,
    String? attachmentId,

    /// Null lets the server use the default cash account.
    String? cashAccountId,
    String? description,
  }) = _VehicleTransactionDraft;
}

/// Records a new entry. [idempotencyKey] is one per user intent.
@freezed
abstract class RecordVehicleTransactionParams
    with _$RecordVehicleTransactionParams {
  const factory RecordVehicleTransactionParams({
    required String vehicleId,
    required VehicleTransactionDraft draft,
    IdempotencyKey? idempotencyKey,
  }) = _RecordVehicleTransactionParams;
}

/// Corrects an entry: the server reverses the earlier postings and posts the
/// new values.
@freezed
abstract class CorrectVehicleTransactionParams
    with _$CorrectVehicleTransactionParams {
  const factory CorrectVehicleTransactionParams({
    required String vehicleId,
    required String transactionId,
    required VehicleTransactionDraft draft,
  }) = _CorrectVehicleTransactionParams;
}

/// Voids an entry with an audited reason.
@freezed
abstract class VoidVehicleTransactionParams
    with _$VoidVehicleTransactionParams {
  const factory VoidVehicleTransactionParams({
    required String vehicleId,
    required String transactionId,
    String? reason,
  }) = _VoidVehicleTransactionParams;
}

/// Updates a vehicle.
@freezed
abstract class UpdateVehicleParams with _$UpdateVehicleParams {
  const factory UpdateVehicleParams({
    required String vehicleId,
    required VehicleDraft draft,
  }) = _UpdateVehicleParams;
}

/// A vehicle's entries for a period.
@freezed
abstract class VehicleLedgerQuery with _$VehicleLedgerQuery {
  const factory VehicleLedgerQuery({
    required String vehicleId,
    @Default(FleetPeriod()) FleetPeriod period,
  }) = _VehicleLedgerQuery;
}
