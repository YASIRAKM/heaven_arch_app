import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/equipment/data/models/equipment_wire.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';

/// `AssetExpenseRequest` in the exact shape of the C# record: camelCase,
/// nulls present, dates `yyyy-MM-dd`, money and quantity as numbers.
abstract final class AssetExpenseRequestModel {
  static Json toJson(AssetExpenseDraft draft) {
    final mode = draft.mode;
    return {
      'kind': EquipmentWire.enumToWire(draft.kind),
      'name': draft.name.trim(),
      'category': draft.category.trim(),
      'entryDate': DateOnly.format(draft.entryDate),
      'quantity': decimalToJson(draft.quantity),
      'amount': decimalToJson(draft.amount),
      'vendorId': draft.vendorId,
      'vendorName': _blankToNull(draft.vendorName),
      'condition': _blankToNull(draft.condition),
      'attachmentId': draft.attachmentId,
      'projectId': draft.projectId,
      'vehicleId': draft.vehicleId,
      // The server ignores the account when the amount is owed to a vendor.
      'cashAccountId': draft.paidFromCashAccount ? draft.cashAccountId : null,
      'mode': mode == null ? null : EquipmentWire.enumToWire(mode),
      'notes': _blankToNull(draft.notes),
      'paidFromCashAccount': draft.paidFromCashAccount,
    };
  }

  static String? _blankToNull(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
