import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_account_form.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_entry_form.dart';
import 'package:heavens_architecture/features/cashbook/presentation/widgets/cash_transfer_form.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

import '../../fixtures/cashbook_fixtures.dart';

const List<ModuleOption<String>> _accounts = [
  ModuleOption(value: 'a1', label: 'Cash in hand'),
  ModuleOption(value: 'a2', label: 'Bank'),
];

List<String> _keys(List<RecordFieldSpec<Object?>> fields) => [
  for (final f in fields) f.key,
];

void main() {
  group('CashEntryForm', () {
    test('uses the ManualCashEntryRequest field names', () {
      final form = CashEntryForm(accounts: _accounts);

      expect(_keys(form.fields), [
        'direction',
        'entryDate',
        'accountId',
        'amount',
        'description',
      ]);
    });

    test('mirrors the server rules: positive amount, description <= 300', () {
      expect(CashEntryForm.amount.rule, NumberRule.positive);
      expect(CashEntryForm.amount.scale, NumberFieldSpec.moneyScale);
      expect(CashEntryForm.description.required, isTrue);
      expect(CashEntryForm.description.maxLength, 300);
    });

    test('starts with a date-only today and the default account', () {
      final form = CashEntryForm(accounts: _accounts);

      final values = form.initialValues(
        today: DateTime(2026, 11, 11, 23, 30),
        defaultAccountId: 'a1',
      );

      expect(values.get(form.entryDate), DateTime.utc(2026, 11, 11));
      expect(values.get(form.account), 'a1');
    });

    test('adds an optional projectId field when projects are supplied', () {
      final form = CashEntryForm(
        accounts: _accounts,
        projects: const [
          ModuleOption(value: 'p1', label: 'Villa - Whitefield'),
        ],
      );

      expect(_keys(form.fields), [
        'direction',
        'entryDate',
        'accountId',
        'amount',
        'description',
        'projectId',
      ]);
      expect(form.project?.required, isFalse);
    });
  });

  group('CashTransferForm', () {
    test('uses the CashTransferRequest field names', () {
      final form = CashTransferForm(accounts: _accounts);

      expect(_keys(form.fields), [
        'fromAccountId',
        'toAccountId',
        'transferDate',
        'amount',
        'description',
      ]);
      expect(CashTransferForm.description.required, isFalse);
    });
  });

  group('CashAccountForm', () {
    test('uses the CashAccountRequest field names', () {
      expect(_keys(CashAccountForm().fields), [
        'name',
        'type',
        'openingBalance',
        'openingDate',
        'isDefault',
        'isActive',
      ]);
      expect(CashAccountForm.name.maxLength, 100);
      expect(CashAccountForm.openingBalance.rule, NumberRule.any);
    });

    test('prefills an account for editing', () {
      final form = CashAccountForm();

      final values = form.editValues(cashAccounts[1]);

      expect(values.get(CashAccountForm.name), 'Bank');
      expect(values.get(CashAccountForm.type), CashAccountKindView.bank);
      expect(values.get(CashAccountForm.isDefault), isFalse);
      expect(values.get(form.openingDate), DateTime.utc(2026, 9));
    });

    test('a new account is active and not default', () {
      final values = CashAccountForm().newAccountValues(
        today: DateTime(2026, 11, 11),
      );

      expect(values.get(CashAccountForm.isActive), isTrue);
      expect(values.get(CashAccountForm.isDefault), isFalse);
    });
  });
}
