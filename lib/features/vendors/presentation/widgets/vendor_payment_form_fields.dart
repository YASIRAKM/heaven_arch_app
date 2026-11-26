import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_cash_account.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_enums.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor_payment_draft.dart';
import 'package:heavens_architecture/features/vendors/domain/vendor_rules.dart';
import 'package:heavens_architecture/features/vendors/presentation/widgets/vendor_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// Record vendor payment fields (React `vendors.formFields`, UX §4.11).
/// Keys are the `VendorPaymentRequest` field names so server validation
/// errors land on the right input; limits mirror
/// `VendorPaymentRequestValidator`. The vendor is the one being viewed, so
/// there is no vendor picker, and project attribution is not offered (UX:
/// "Project attribution only if source has it").
abstract final class VendorPaymentFormFields {
  static final paymentDate = DateFieldSpec(
    key: 'paymentDate',
    label: 'Payment date',
    required: true,
  );

  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    unit: '₹',
    required: true,
    rule: NumberRule.positive,
    placeholder: '0',
  );

  static final mode = SelectFieldSpec<PaymentMode>(
    key: 'mode',
    label: 'Method',
    required: true,
    options: [
      for (final mode in const [
        PaymentMode.bank,
        PaymentMode.upi,
        PaymentMode.cheque,
        PaymentMode.cash,
      ])
        ModuleOption(value: mode, label: mode.label),
    ],
  );

  /// Optional: the server pays from the default active account when blank.
  static SelectFieldSpec<String> account(
    List<VendorCashAccount> accounts,
  ) => SelectFieldSpec<String>(
    key: 'cashAccountId',
    label: 'Paid from',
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
    placeholder: 'UTR, cheque or receipt number',
    maxLength: VendorLimits.paymentReferenceMaxLength,
  );

  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: VendorLimits.paymentNotesMaxLength,
  );

  static List<RecordFieldSpec<Object?>> fields(
    List<VendorCashAccount> accounts,
  ) => [paymentDate, amount, mode, account(accounts), reference, notes];

  /// Today's date and no amount; the user chooses the method.
  static RecordFormValues initial({required DateTime today}) =>
      const RecordFormValues.empty().set(paymentDate, DateOnly.from(today));

  /// The request for the submitted [values]. The form has already checked
  /// that date, amount and method are present.
  static VendorPaymentDraft draftOf(
    RecordFormValues values, {
    required DateTime today,
  }) => VendorPaymentDraft(
    paymentDate: values.get(paymentDate) ?? DateOnly.from(today),
    amount: values.get(amount) ?? Decimal.zero,
    mode: values.get(mode) ?? PaymentMode.unknown,
    cashAccountId: values.get(account(const [])),
    reference: values.get(reference),
    notes: values.get(notes),
  );
}
