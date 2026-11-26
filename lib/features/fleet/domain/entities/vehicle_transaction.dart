import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';

part 'vehicle_transaction.freezed.dart';

/// One income or expense entry for a vehicle (`VehicleTransactionDto`).
@freezed
abstract class VehicleTransaction with _$VehicleTransaction {
  const factory VehicleTransaction({
    required String id,
    required String vehicleId,

    /// Date only, held as `DateTime.utc(y, m, d)`.
    required DateTime transactionDate,
    required VehicleTransactionDirection direction,
    required VehicleTransactionCategory category,
    required Decimal amount,
    required String cashAccountId,
    required PaymentMode mode,
    required RecordStatus status,
    required DateTime createdAtUtc,
    String? projectId,
    String? attachmentId,
    String? description,
  }) = _VehicleTransaction;

  const VehicleTransaction._();

  bool get isVoided => status == RecordStatus.voided;
}
