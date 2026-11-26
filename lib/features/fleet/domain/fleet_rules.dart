import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';

/// Mirrors `VehicleRequestValidator` and `VehicleTransactionRequestValidator`
/// (`Application/Features/Vehicles/VehicleContracts.cs`) for fast feedback.
/// The server still decides. Returns null when the draft passes.
abstract final class FleetRules {
  static const incomeCategoryMessage =
      'Income transactions use the Income category.';
  static const expenseCategoryMessage =
      'Expense transactions need an expense category (Fuel, DriverBata, '
      'Maintenance, Parts, Insurance, PermitFitness, Toll, Other).';
  static const _directionRangeMessage =
      "'Direction' has a range of values which does not include the "
      'chosen value.';
  static const _categoryRangeMessage =
      "'Category' has a range of values which does not include the "
      'chosen value.';

  static ValidationFailure? checkTransaction(VehicleTransactionDraft draft) {
    final fields = <String, List<String>>{};
    if (draft.amount <= Decimal.zero) {
      fields['amount'] = ["'Amount' must be greater than '0'."];
    }
    if ((draft.description?.length ?? 0) > 1000) {
      fields['description'] = [
        "The length of 'Description' must be 1000 characters or fewer.",
      ];
    }
    final category = draft.category;
    switch (draft.direction) {
      case VehicleTransactionDirection.income
          when category != VehicleTransactionCategory.income:
        fields['category'] = [incomeCategoryMessage];
      case VehicleTransactionDirection.expense
          when category == VehicleTransactionCategory.income:
        fields['category'] = [expenseCategoryMessage];
      case VehicleTransactionDirection.unknown:
        fields['direction'] = [_directionRangeMessage];
      case _:
        break;
    }
    if (category == VehicleTransactionCategory.unknown) {
      fields['category'] = [_categoryRangeMessage];
    }
    return _failure(fields);
  }

  static ValidationFailure? checkVehicle(VehicleDraft draft) {
    final fields = <String, List<String>>{};
    void limit(String key, String label, String? value, int max) {
      if ((value?.length ?? 0) > max) {
        fields[key] = [
          "The length of '$label' must be $max characters or fewer.",
        ];
      }
    }

    if (draft.name.trim().isEmpty) {
      fields['name'] = ["'Name' must not be empty."];
    } else {
      limit('name', 'Name', draft.name, 200);
    }
    if (draft.registrationNumber.trim().isEmpty) {
      fields['registrationNumber'] = [
        "'Registration Number' must not be empty.",
      ];
    } else {
      limit(
        'registrationNumber',
        'Registration Number',
        draft.registrationNumber,
        50,
      );
    }
    limit('vehicleType', 'Vehicle Type', draft.vehicleType, 100);
    limit('model', 'Model', draft.model, 200);
    limit('operatorName', 'Operator Name', draft.operatorName, 200);
    limit('notes', 'Notes', draft.notes, 2000);
    if (draft.ownership == VehicleOwnership.unknown) {
      fields['ownership'] = ['Choose the ownership.'];
    }
    if (draft.status == VehicleStatus.unknown) {
      fields['status'] = ['Choose the status.'];
    }
    return _failure(fields);
  }

  static ValidationFailure? _failure(Map<String, List<String>> fields) =>
      fields.isEmpty
      ? null
      : ValidationFailure(
          message: 'One or more fields are invalid.',
          fields: fields,
        );
}
