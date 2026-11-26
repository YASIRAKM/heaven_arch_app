import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/fleet/data/models/fleet_wire.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';

/// Request bodies for the vehicle endpoints, in the exact shape of the C#
/// records: camelCase, nulls present, dates `yyyy-MM-dd`, money as numbers.
abstract final class FleetRequestModels {
  /// `VehicleRequest`.
  static Json vehicle(VehicleDraft draft) => {
    'name': draft.name.trim(),
    'vehicleType': _blankToNull(draft.vehicleType),
    'registrationNumber': draft.registrationNumber.trim(),
    'model': _blankToNull(draft.model),
    'ownership': FleetWire.enumToWire(draft.ownership),
    'operatorEmployeeId': draft.operatorEmployeeId,
    'operatorName': _blankToNull(draft.operatorName),
    'status': FleetWire.enumToWire(draft.status),
    'notes': _blankToNull(draft.notes),
  };

  /// `VehicleTransactionRequest`.
  static Json transaction(VehicleTransactionDraft draft) => {
    'transactionDate': DateOnly.format(draft.transactionDate),
    'direction': FleetWire.enumToWire(draft.direction),
    'category': FleetWire.enumToWire(draft.category),
    'amount': decimalToJson(draft.amount),
    'projectId': draft.projectId,
    'attachmentId': draft.attachmentId,
    'cashAccountId': draft.cashAccountId,
    'mode': FleetWire.enumToWire(draft.mode),
    'description': _blankToNull(draft.description),
  };

  static String? _blankToNull(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
