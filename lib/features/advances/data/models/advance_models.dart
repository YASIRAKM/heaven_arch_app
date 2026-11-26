import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';

/// Wire form of `ClientAdvanceDto`.
final class ClientAdvanceModel {
  const ClientAdvanceModel(this._advance);

  factory ClientAdvanceModel.fromJson(Json json) => ClientAdvanceModel(
    ClientAdvance(
      id: json.str('id'),
      projectId: json.str('projectId'),
      receivedDate: json.date('receivedDate'),
      amount: json.decimal('amount'),
      mode: json.readEnum('mode', PaymentMode.values, PaymentMode.unknown),
      cashAccountId: json.str('cashAccountId'),
      reference: json.strOrNull('reference'),
      notes: json.strOrNull('notes'),
      status: json.readEnum(
        'status',
        RecordStatus.values,
        RecordStatus.unknown,
      ),
      createdAtUtc: json.utc('createdAtUtc'),
    ),
  );

  final ClientAdvance _advance;

  Json toJson() => {
    'id': _advance.id,
    'projectId': _advance.projectId,
    'receivedDate': dateToJson(_advance.receivedDate),
    'amount': decimalToJson(_advance.amount),
    'mode': enumToWire(_advance.mode),
    'cashAccountId': _advance.cashAccountId,
    'reference': _advance.reference,
    'notes': _advance.notes,
    'status': enumToWire(_advance.status),
    'createdAtUtc': _advance.createdAtUtc.toUtc().toIso8601String(),
  };

  ClientAdvance toEntity() => _advance;
}

/// `ClientAdvanceRequest`. Every key is sent, nulls kept; blank text is
/// sent as null.
final class ClientAdvanceRequestModel {
  const ClientAdvanceRequestModel(this._draft);

  final ClientAdvanceDraft _draft;

  Json toJson() => {
    'receivedDate': dateToJson(_draft.receivedDate),
    'amount': decimalToJson(_draft.amount),
    'mode': enumToWire(_draft.mode),
    'cashAccountId': _draft.cashAccountId,
    'reference': blankToNull(_draft.reference),
    'notes': blankToNull(_draft.notes),
  };
}

/// Wire form of `EmployeeAdvanceDto`.
final class EmployeeAdvanceModel {
  const EmployeeAdvanceModel(this._advance);

  factory EmployeeAdvanceModel.fromJson(Json json) => EmployeeAdvanceModel(
    EmployeeAdvance(
      id: json.str('id'),
      employeeId: json.str('employeeId'),
      advanceDate: json.date('advanceDate'),
      amount: json.decimal('amount'),
      reason: json.strOrNull('reason'),
      status: json.readEnum(
        'status',
        AdvanceStatus.values,
        AdvanceStatus.unknown,
      ),
      cashAccountId: json.str('cashAccountId'),
      recoveredInPaymentId: json.strOrNull('recoveredInPaymentId'),
      createdAtUtc: json.utc('createdAtUtc'),
    ),
  );

  final EmployeeAdvance _advance;

  Json toJson() => {
    'id': _advance.id,
    'employeeId': _advance.employeeId,
    'advanceDate': dateToJson(_advance.advanceDate),
    'amount': decimalToJson(_advance.amount),
    'reason': _advance.reason,
    'status': enumToWire(_advance.status),
    'cashAccountId': _advance.cashAccountId,
    'recoveredInPaymentId': _advance.recoveredInPaymentId,
    'createdAtUtc': _advance.createdAtUtc.toUtc().toIso8601String(),
  };

  EmployeeAdvance toEntity() => _advance;
}

/// `EmployeeAdvanceRequest`.
final class EmployeeAdvanceRequestModel {
  const EmployeeAdvanceRequestModel(this._draft);

  final EmployeeAdvanceDraft _draft;

  Json toJson() => {
    'advanceDate': dateToJson(_draft.advanceDate),
    'amount': decimalToJson(_draft.amount),
    'reason': blankToNull(_draft.reason),
    'cashAccountId': _draft.cashAccountId,
  };
}

/// Trimmed text, or null when blank.
String? blankToNull(String? value) {
  final trimmed = value?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}
