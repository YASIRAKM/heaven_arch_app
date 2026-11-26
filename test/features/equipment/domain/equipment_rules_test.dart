import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/equipment_rules.dart';

import '../fixtures/equipment_fixtures.dart';

void main() {
  // Each case mirrors one `AssetExpenseRequestValidator` rule.
  test('accepts a complete overhead', () {
    expect(EquipmentRules.checkDraft(overheadDraft), isNull);
  });

  test('rejects a blank name', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(name: '  '),
    );

    expect(failure?.fields.keys, ['name']);
  });

  test('rejects a category over 100 characters', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(category: 'x' * 101),
    );

    expect(failure?.fields.keys, ['category']);
  });

  test('rejects zero quantity and zero amount', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(quantity: Decimal.zero, amount: Decimal.zero),
    );

    expect(failure?.fields.keys, containsAll(['quantity', 'amount']));
  });

  test('a site expense must name a project', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(kind: AssetExpenseKind.siteExpense),
    );

    expect(failure?.fields['projectId'], [
      EquipmentRules.siteExpenseProjectMessage,
    ]);
  });

  test('a site expense with a project passes', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(
        kind: AssetExpenseKind.siteExpense,
        projectId: projectId,
      ),
    );

    expect(failure, isNull);
  });

  test('an amount owed on credit needs a vendor', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(paidFromCashAccount: false),
    );

    expect(failure?.fields['vendorId'], [
      EquipmentRules.vendorRequiredMessage,
    ]);
  });

  test('an unknown kind is rejected', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(kind: AssetExpenseKind.unknown),
    );

    expect(failure?.fields.keys, contains('kind'));
  });

  test('notes over 2000 characters are rejected', () {
    final failure = EquipmentRules.checkDraft(
      overheadDraft.copyWith(notes: 'n' * 2001),
    );

    expect(failure?.fields.keys, ['notes']);
  });
}
