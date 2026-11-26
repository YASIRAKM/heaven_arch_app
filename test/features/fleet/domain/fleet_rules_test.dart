import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/fleet_rules.dart';

import '../fixtures/fleet_fixtures.dart';

// Expectations follow `VehicleRequestValidator` and
// `VehicleTransactionRequestValidator` in `VehicleContracts.cs`.
void main() {
  group('checkTransaction', () {
    test('accepts a categorised expense', () {
      expect(FleetRules.checkTransaction(expenseDraft), isNull);
    });

    test('accepts income with the Income category', () {
      final draft = expenseDraft.copyWith(
        direction: VehicleTransactionDirection.income,
        category: VehicleTransactionCategory.income,
      );

      expect(FleetRules.checkTransaction(draft), isNull);
    });

    test('rejects an expense with the Income category', () {
      final draft = expenseDraft.copyWith(
        category: VehicleTransactionCategory.income,
      );

      expect(FleetRules.checkTransaction(draft)?.fields['category'], [
        FleetRules.expenseCategoryMessage,
      ]);
    });

    test('rejects a zero amount', () {
      final draft = expenseDraft.copyWith(amount: Decimal.zero);

      expect(
        FleetRules.checkTransaction(draft)?.fields.keys,
        contains('amount'),
      );
    });

    test('rejects a description over 1000 characters', () {
      final draft = expenseDraft.copyWith(description: 'x' * 1001);

      expect(
        FleetRules.checkTransaction(draft)?.fields.keys,
        contains('description'),
      );
    });
  });

  group('checkVehicle', () {
    test('accepts a complete draft', () {
      expect(FleetRules.checkVehicle(vehicleDraft), isNull);
    });

    test('rejects a blank registration number', () {
      final draft = vehicleDraft.copyWith(registrationNumber: '');

      expect(
        FleetRules.checkVehicle(draft)?.fields.keys,
        contains('registrationNumber'),
      );
    });

    test('rejects a registration number over 50 characters', () {
      final draft = vehicleDraft.copyWith(registrationNumber: 'K' * 51);

      expect(
        FleetRules.checkVehicle(draft)?.fields.keys,
        contains('registrationNumber'),
      );
    });

    test('rejects an unknown ownership', () {
      final draft = vehicleDraft.copyWith(ownership: VehicleOwnership.unknown);

      expect(
        FleetRules.checkVehicle(draft)?.fields.keys,
        contains('ownership'),
      );
    });
  });
}
