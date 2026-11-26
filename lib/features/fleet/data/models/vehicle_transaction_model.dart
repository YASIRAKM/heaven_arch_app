import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';

/// Wire form of `VehicleTransactionDto`.
final class VehicleTransactionModel {
  const VehicleTransactionModel({
    required this.id,
    required this.vehicleId,
    required this.transactionDate,
    required this.direction,
    required this.category,
    required this.amount,
    required this.cashAccountId,
    required this.mode,
    required this.status,
    required this.createdAtUtc,
    this.projectId,
    this.attachmentId,
    this.description,
  });

  factory VehicleTransactionModel.fromJson(Json json) =>
      VehicleTransactionModel(
        id: FleetWire.string(json, 'id'),
        vehicleId: FleetWire.string(json, 'vehicleId'),
        transactionDate: FleetWire.dateOnly(json, 'transactionDate'),
        direction: FleetWire.enumFromWire(
          json['direction'],
          VehicleTransactionDirection.values,
          VehicleTransactionDirection.unknown,
        ),
        category: FleetWire.enumFromWire(
          json['category'],
          VehicleTransactionCategory.values,
          VehicleTransactionCategory.unknown,
        ),
        amount: FleetWire.decimal(json, 'amount'),
        projectId: FleetWire.optionalString(json, 'projectId'),
        attachmentId: FleetWire.optionalString(json, 'attachmentId'),
        cashAccountId: FleetWire.string(json, 'cashAccountId'),
        mode: FleetWire.enumFromWire(
          json['mode'],
          PaymentMode.values,
          PaymentMode.unknown,
        ),
        description: FleetWire.optionalString(json, 'description'),
        status: FleetWire.enumFromWire(
          json['status'],
          RecordStatus.values,
          RecordStatus.unknown,
        ),
        createdAtUtc: FleetWire.utc(json, 'createdAtUtc'),
      );

  final String id;
  final String vehicleId;
  final DateTime transactionDate;
  final VehicleTransactionDirection direction;
  final VehicleTransactionCategory category;
  final Decimal amount;
  final String? projectId;
  final String? attachmentId;
  final String cashAccountId;
  final PaymentMode mode;
  final String? description;
  final RecordStatus status;
  final DateTime createdAtUtc;

  Json toJson() => {
    'id': id,
    'vehicleId': vehicleId,
    'transactionDate': DateOnly.format(transactionDate),
    'direction': FleetWire.enumToWire(direction),
    'category': FleetWire.enumToWire(category),
    'amount': decimalToJson(amount),
    'projectId': projectId,
    'attachmentId': attachmentId,
    'cashAccountId': cashAccountId,
    'mode': FleetWire.enumToWire(mode),
    'description': description,
    'status': FleetWire.enumToWire(status),
    'createdAtUtc': const UtcDateTimeConverter().toJson(createdAtUtc),
  };

  VehicleTransaction toEntity() => VehicleTransaction(
    id: id,
    vehicleId: vehicleId,
    transactionDate: transactionDate,
    direction: direction,
    category: category,
    amount: amount,
    projectId: projectId,
    attachmentId: attachmentId,
    cashAccountId: cashAccountId,
    mode: mode,
    description: description,
    status: status,
    createdAtUtc: createdAtUtc,
  );
}
