import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/presentation/widgets/advance_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// Field specs for the advances forms. Keys are the API field names so
/// server field errors land on the right input; limits mirror
/// `ClientAdvanceRequestValidator`, `EmployeeAdvanceRequestValidator` and
/// `CancelAdvanceRequestValidator`. The server still decides.
abstract final class AdvanceFormFields {
  static const party = TextFieldSpec(
    key: 'party',
    label: 'Recorded for',
    readOnly: true,
    fullWidth: true,
  );

  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    unit: '₹',
    required: true,
    rule: NumberRule.positive,
    placeholder: '0',
  );

  static final receivedDate = DateFieldSpec(
    key: 'receivedDate',
    label: 'Date received',
    required: true,
  );

  static final advanceDate = DateFieldSpec(
    key: 'advanceDate',
    label: 'Issue date',
    required: true,
  );

  static const mode = SelectFieldSpec<PaymentMode>(
    key: 'mode',
    label: 'Payment method',
    required: true,
    options: [
      ModuleOption(value: PaymentMode.bank, label: 'Bank transfer'),
      ModuleOption(value: PaymentMode.upi, label: 'UPI'),
      ModuleOption(value: PaymentMode.cheque, label: 'Cheque'),
      ModuleOption(value: PaymentMode.cash, label: 'Cash'),
    ],
  );

  static SelectFieldSpec<String> account(
    List<CashAccountOption> accounts,
  ) => SelectFieldSpec<String>(
    key: 'cashAccountId',
    label: 'Account',
    helperText: 'Leave blank to use the default account.',
    options: [
      for (final a in accounts)
        ModuleOption(
          value: a.id,
          label:
              '${a.name} · ${a.type.label}${a.isDefault ? ' (default)' : ''}',
        ),
    ],
  );

  static const reference = TextFieldSpec(
    key: 'reference',
    label: 'Reference',
    placeholder: 'Receipt or transaction number',
    maxLength: 200,
  );

  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Note',
    maxLength: 1000,
  );

  static const reason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason',
    maxLength: 300,
  );

  static const cancelReason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason for cancelling',
    required: true,
    maxLength: 300,
    helperText: 'Recorded in the audit trail.',
  );

  static List<RecordFieldSpec<Object?>> clientReceipt(
    List<CashAccountOption> accounts,
  ) => [
    party,
    amount,
    receivedDate,
    mode,
    account(accounts),
    reference,
    notes,
  ];

  static List<RecordFieldSpec<Object?>> employeeAdvance(
    List<CashAccountOption> accounts,
  ) => [party, amount, advanceDate, account(accounts), reason];

  static RecordFormValues initialClientReceipt({
    required String partyLabel,
    required DateTime today,
  }) => const RecordFormValues.empty()
      .set(party, partyLabel)
      .set(receivedDate, DateOnly.from(today));

  static RecordFormValues initialEmployeeAdvance({
    required String partyLabel,
    required DateTime today,
  }) => const RecordFormValues.empty()
      .set(party, partyLabel)
      .set(advanceDate, DateOnly.from(today));

  static ClientAdvanceDraft clientDraftOf(RecordFormValues v) =>
      ClientAdvanceDraft(
        receivedDate: v.get(receivedDate) ?? DateOnly.from(DateTime.now()),
        amount: v.get(amount) ?? Decimal.zero,
        mode: v.get(mode) ?? PaymentMode.bank,
        cashAccountId: v.get(account(const [])),
        reference: v.get(reference),
        notes: v.get(notes),
      );

  static EmployeeAdvanceDraft employeeDraftOf(RecordFormValues v) =>
      EmployeeAdvanceDraft(
        advanceDate: v.get(advanceDate) ?? DateOnly.from(DateTime.now()),
        amount: v.get(amount) ?? Decimal.zero,
        cashAccountId: v.get(account(const [])),
        reason: v.get(reason),
      );
}
