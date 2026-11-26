import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_wire.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';

/// Wire form of `AssetExpenseDto`.
final class AssetExpenseModel {
  const AssetExpenseModel({
    required this.id,
    required this.kind,
    required this.name,
    required this.category,
    required this.entryDate,
    required this.quantity,
    required this.amount,
    required this.status,
    required this.sourceMode,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.vendorId,
    this.vendorName,
    this.condition,
    this.attachmentId,
    this.projectId,
    this.vehicleId,
    this.cashAccountId,
    this.mode,
    this.notes,
    this.voidedAtUtc,
    this.voidReason,
  });

  factory AssetExpenseModel.fromJson(Json json) {
    final voidedAt = EquipmentWire.optionalString(json, 'voidedAtUtc');
    final mode = json['mode'];
    return AssetExpenseModel(
      id: EquipmentWire.string(json, 'id'),
      kind: EquipmentWire.enumFromWire(
        json['kind'],
        AssetExpenseKind.values,
        AssetExpenseKind.unknown,
      ),
      name: EquipmentWire.string(json, 'name'),
      category: EquipmentWire.string(json, 'category'),
      entryDate: EquipmentWire.dateOnly(json, 'entryDate'),
      quantity: EquipmentWire.decimal(json, 'quantity'),
      amount: EquipmentWire.decimal(json, 'amount'),
      vendorId: EquipmentWire.optionalString(json, 'vendorId'),
      vendorName: EquipmentWire.optionalString(json, 'vendorName'),
      condition: EquipmentWire.optionalString(json, 'condition'),
      status: EquipmentWire.enumFromWire(
        json['status'],
        ExpenseStatus.values,
        ExpenseStatus.unknown,
      ),
      attachmentId: EquipmentWire.optionalString(json, 'attachmentId'),
      projectId: EquipmentWire.optionalString(json, 'projectId'),
      vehicleId: EquipmentWire.optionalString(json, 'vehicleId'),
      cashAccountId: EquipmentWire.optionalString(json, 'cashAccountId'),
      mode: mode == null
          ? null
          : EquipmentWire.enumFromWire(
              mode,
              ExpensePaymentMode.values,
              ExpensePaymentMode.unknown,
            ),
      notes: EquipmentWire.optionalString(json, 'notes'),
      sourceMode: EquipmentWire.enumFromWire(
        json['sourceMode'],
        ExpenseSourceMode.values,
        ExpenseSourceMode.unknown,
      ),
      voidedAtUtc: voidedAt == null
          ? null
          : EquipmentWire.utc(json, 'voidedAtUtc'),
      voidReason: EquipmentWire.optionalString(json, 'voidReason'),
      createdAtUtc: EquipmentWire.utc(json, 'createdAtUtc'),
      updatedAtUtc: EquipmentWire.utc(json, 'updatedAtUtc'),
    );
  }

  final String id;
  final AssetExpenseKind kind;
  final String name;
  final String category;
  final DateTime entryDate;
  final Decimal quantity;
  final Decimal amount;
  final String? vendorId;
  final String? vendorName;
  final String? condition;
  final ExpenseStatus status;
  final String? attachmentId;
  final String? projectId;
  final String? vehicleId;
  final String? cashAccountId;
  final ExpensePaymentMode? mode;
  final String? notes;
  final ExpenseSourceMode sourceMode;
  final DateTime? voidedAtUtc;
  final String? voidReason;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  Json toJson() {
    const utc = UtcDateTimeConverter();
    final mode = this.mode;
    final voidedAt = voidedAtUtc;
    return {
      'id': id,
      'kind': EquipmentWire.enumToWire(kind),
      'name': name,
      'category': category,
      'entryDate': DateOnly.format(entryDate),
      'quantity': decimalToJson(quantity),
      'amount': decimalToJson(amount),
      'vendorId': vendorId,
      'vendorName': vendorName,
      'condition': condition,
      'status': EquipmentWire.enumToWire(status),
      'attachmentId': attachmentId,
      'projectId': projectId,
      'vehicleId': vehicleId,
      'cashAccountId': cashAccountId,
      'mode': mode == null ? null : EquipmentWire.enumToWire(mode),
      'notes': notes,
      'sourceMode': EquipmentWire.enumToWire(sourceMode),
      'voidedAtUtc': voidedAt == null ? null : utc.toJson(voidedAt),
      'voidReason': voidReason,
      'createdAtUtc': utc.toJson(createdAtUtc),
      'updatedAtUtc': utc.toJson(updatedAtUtc),
    };
  }

  AssetExpense toEntity() => AssetExpense(
    id: id,
    kind: kind,
    name: name,
    category: category,
    entryDate: entryDate,
    quantity: quantity,
    amount: amount,
    vendorId: vendorId,
    vendorName: vendorName,
    condition: condition,
    status: status,
    attachmentId: attachmentId,
    projectId: projectId,
    vehicleId: vehicleId,
    cashAccountId: cashAccountId,
    mode: mode,
    notes: notes,
    sourceMode: sourceMode,
    voidedAtUtc: voidedAtUtc,
    voidReason: voidReason,
    createdAtUtc: createdAtUtc,
    updatedAtUtc: updatedAtUtc,
  );
}
