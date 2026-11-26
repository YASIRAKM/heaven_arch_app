import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';

/// Mirrors `AssetExpenseRequestValidator`
/// (`Application/Features/AssetsAndExpenses/AssetExpenseContracts.cs`) for
/// fast feedback. The server still decides. Returns null when the draft
/// passes.
abstract final class EquipmentRules {
  static const siteExpenseProjectMessage =
      'A site expense must be linked to a project.';
  static const vendorRequiredMessage =
      'When the expense is not paid from a cash/bank account, choose the '
      'vendor it is owed to.';

  static ValidationFailure? checkDraft(AssetExpenseDraft draft) {
    final fields = <String, List<String>>{};
    void limit(String key, String label, String? value, int max) {
      if ((value?.length ?? 0) > max) {
        fields[key] = [
          "The length of '$label' must be $max characters or fewer.",
        ];
      }
    }

    if (draft.kind == AssetExpenseKind.unknown) {
      fields['kind'] = ['Choose what kind of record this is.'];
    }
    if (draft.name.trim().isEmpty) {
      fields['name'] = ["'Name' must not be empty."];
    } else {
      limit('name', 'Name', draft.name, 200);
    }
    if (draft.category.trim().isEmpty) {
      fields['category'] = ["'Category' must not be empty."];
    } else {
      limit('category', 'Category', draft.category, 100);
    }
    if (draft.quantity <= Decimal.zero) {
      fields['quantity'] = ["'Quantity' must be greater than '0'."];
    }
    if (draft.amount <= Decimal.zero) {
      fields['amount'] = ["'Amount' must be greater than '0'."];
    }
    limit('vendorName', 'Vendor Name', draft.vendorName, 200);
    limit('condition', 'Condition', draft.condition, 100);
    limit('notes', 'Notes', draft.notes, 2000);
    if (draft.kind == AssetExpenseKind.siteExpense && draft.projectId == null) {
      fields['projectId'] = [siteExpenseProjectMessage];
    }
    if (!draft.paidFromCashAccount && draft.vendorId == null) {
      fields['vendorId'] = [vendorRequiredMessage];
    }
    return fields.isEmpty
        ? null
        : ValidationFailure(
            message: 'One or more fields are invalid.',
            fields: fields,
          );
  }
}
