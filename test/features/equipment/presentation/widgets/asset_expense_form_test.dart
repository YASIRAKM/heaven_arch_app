import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/presentation/widgets/asset_expense_form.dart';

import '../../fixtures/equipment_fixtures.dart';

void main() {
  AssetExpenseForm form(AssetExpenseKind kind, {AssetExpense? existing}) =>
      AssetExpenseForm(
        kind: kind,
        existing: existing,
        projects: const [projectOption],
        vehicles: const [vehicleOption],
        vendors: const [vendorOption],
        cashAccounts: const [cashOption],
      );

  List<String> keys(AssetExpenseForm f) => [for (final s in f.fields) s.key];

  test('equipment has condition and no allocation', () {
    final f = form(AssetExpenseKind.asset);

    expect(keys(f), contains('condition'));
    expect(keys(f), isNot(contains('projectId')));
    expect(keys(f), isNot(contains('vehicleId')));
    expect(f.title, 'Add equipment');
  });

  test('an overhead may be allocated to a project or a vehicle', () {
    final f = form(AssetExpenseKind.overhead);

    expect(keys(f), containsAll(['projectId', 'vehicleId']));
    expect(keys(f), isNot(contains('condition')));
    expect(f.project.required, isFalse);
    expect(f.title, 'Record overhead');
  });

  test('a site expense requires a project and offers no "Not allocated"', () {
    final f = form(AssetExpenseKind.siteExpense);

    expect(f.project.required, isTrue);
    expect(f.project.options.map((o) => o.value), isNot(contains(null)));
    expect(keys(f), isNot(contains('vehicleId')));
  });

  test('a new record starts today, quantity one, paid from an account', () {
    final f = form(AssetExpenseKind.overhead);
    final today = DateTime.utc(2026, 11, 12);

    final draft = f.toDraft(
      f
          .initialValues(today: today)
          .set(f.name, 'Office rent')
          .set(f.category, 'Rent')
          .set(AssetExpenseForm.amount, d('12000')),
    );

    expect(draft.entryDate, today);
    expect(draft.quantity, d('1'));
    expect(draft.paidFromCashAccount, isTrue);
    expect(draft.kind, AssetExpenseKind.overhead);
    expect(draft.attachmentId, isNull);
  });

  test('correcting equipment keeps its attachment and hidden fields', () {
    final f = form(AssetExpenseKind.asset, existing: mixer);

    final draft = f.toDraft(f.initialValues());

    expect(f.title, 'Correct record');
    expect(draft.attachmentId, 'file-9');
    expect(draft.condition, 'Good');
    expect(draft.vendorId, 'v1');
    expect(draft.amount, d('86000'));
  });

  test('correcting a site expense keeps its project', () {
    final f = form(AssetExpenseKind.siteExpense, existing: siteExpense);

    final draft = f.toDraft(f.initialValues());

    expect(draft.projectId, projectId);
    expect(draft.cashAccountId, cashAccountId);
  });

  test('keeps a saved vendor outside the loaded options', () {
    final f = AssetExpenseForm(
      kind: AssetExpenseKind.asset,
      existing: mixer.copyWith(vendorId: 'other-vendor'),
      projects: const [],
      vehicles: const [],
      vendors: const [],
      cashAccounts: const [],
    );

    expect(f.vendor.options.map((o) => o.value), contains('other-vendor'));
  });

  test('preselects initialProjectId for a new site expense', () {
    final f = AssetExpenseForm(
      kind: AssetExpenseKind.siteExpense,
      initialProjectId: 'p-custom',
      initialProjectName: 'Meridian Villa',
      projects: const [],
      vehicles: const [],
      vendors: const [],
      cashAccounts: const [],
    );

    expect(f.project.options.map((o) => o.value), contains('p-custom'));
    expect(f.initialValues().get(f.project), 'p-custom');
  });
}
