import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// "Transfer between accounts" (API `CashTransferRequest`): one outflow and
/// one inflow, excluded from profit and loss. Keys are the API field names.
final class CashTransferForm {
  CashTransferForm({required List<ModuleOption<String>> accounts})
    : fromAccount = SelectFieldSpec<String>(
        key: 'fromAccountId',
        label: 'From account',
        required: true,
        options: accounts,
      ),
      toAccount = SelectFieldSpec<String>(
        key: 'toAccountId',
        label: 'To account',
        required: true,
        options: accounts,
        helperText: 'Must differ from the From account',
      ),
      transferDate = DateFieldSpec(
        key: 'transferDate',
        label: 'Date',
        required: true,
      );

  /// `CashTransferRequestValidator`: greater than zero.
  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    unit: '₹',
    required: true,
    rule: NumberRule.positive,
    placeholder: '0',
  );

  /// Optional; the server writes "Transfer A → B" when it is blank.
  static const description = TextFieldSpec(
    key: 'description',
    label: 'Description',
    maxLength: 300,
    fullWidth: true,
    helperText: 'Optional',
  );

  static const note =
      'A transfer moves money between your own accounts. It is not income or '
      'expense.';

  final SelectFieldSpec<String> fromAccount;
  final SelectFieldSpec<String> toAccount;
  final DateFieldSpec transferDate;

  List<RecordFieldSpec<Object?>> get fields => [
    fromAccount,
    toAccount,
    transferDate,
    amount,
    description,
  ];

  RecordFormValues initialValues({required DateTime today}) =>
      const RecordFormValues.empty().set(transferDate, DateOnly.from(today));
}
