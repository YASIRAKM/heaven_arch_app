import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_kind_view.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_view_data.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// Add or edit a cash account (API `CashAccountRequest`). Keys are the API
/// field names.
final class CashAccountForm {
  CashAccountForm()
    : openingDate = DateFieldSpec(
        key: 'openingDate',
        label: 'Opening date',
        required: true,
      );

  /// `CashAccountRequestValidator`: required, at most 100 characters.
  static const name = TextFieldSpec(
    key: 'name',
    label: 'Account name',
    required: true,
    maxLength: 100,
    placeholder: 'For example, Cash in hand',
  );

  static const type = SelectFieldSpec<CashAccountKindView>(
    key: 'type',
    label: 'Type',
    required: true,
    options: [
      ModuleOption(value: CashAccountKindView.cash, label: 'Cash'),
      ModuleOption(value: CashAccountKindView.bank, label: 'Bank'),
      ModuleOption(value: CashAccountKindView.upi, label: 'UPI'),
    ],
  );

  /// May be negative, as an overdrawn bank account is.
  static const openingBalance = NumberFieldSpec(
    key: 'openingBalance',
    label: 'Opening balance',
    unit: '₹',
    required: true,
    rule: NumberRule.any,
    placeholder: '0',
  );

  static const isDefault = SelectFieldSpec<bool>(
    key: 'isDefault',
    label: 'Default account',
    required: true,
    helperText: 'Postings without an account use the default',
    options: [
      ModuleOption(value: true, label: 'Yes'),
      ModuleOption(value: false, label: 'No'),
    ],
  );

  static const isActive = SelectFieldSpec<bool>(
    key: 'isActive',
    label: 'Active',
    required: true,
    helperText: 'Inactive accounts cannot take new movements',
    options: [
      ModuleOption(value: true, label: 'Yes'),
      ModuleOption(value: false, label: 'No'),
    ],
  );

  final DateFieldSpec openingDate;

  List<RecordFieldSpec<Object?>> get fields => [
    name,
    type,
    openingBalance,
    openingDate,
    isDefault,
    isActive,
  ];

  /// Starting values for a new account.
  RecordFormValues newAccountValues({required DateTime today}) =>
      const RecordFormValues.empty()
          .set(openingDate, DateOnly.from(today))
          .set(isDefault, false)
          .set(isActive, true);

  /// The account's current values, for editing.
  RecordFormValues editValues(CashAccountViewData account) =>
      const RecordFormValues.empty()
          .set(name, account.name)
          .set(
            type,
            account.kind == CashAccountKindView.unknown ? null : account.kind,
          )
          .set(openingBalance, account.openingBalance)
          .set(openingDate, account.openingDate)
          .set(isDefault, account.isDefault)
          .set(isActive, account.isActive);
}
