import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_direction_view.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// "Record cash movement" (API `ManualCashEntryRequest`). Keys are the API
/// field names, so server field errors land on the matching field.
///
/// The prototype's source type, party reference and payment method have no
/// API field and are not asked for.
final class CashEntryForm {
  CashEntryForm({
    required List<ModuleOption<String>> accounts,
    List<ModuleOption<String>> projects = const [],
  }) : account = SelectFieldSpec<String>(
         key: 'accountId',
         label: 'Account',
         required: true,
         options: accounts,
         helperText: 'Active cash, bank or UPI account',
       ),
       entryDate = DateFieldSpec(
         key: 'entryDate',
         label: 'Date',
         required: true,
       ),
       project = projects.isEmpty
           ? null
           : SelectFieldSpec<String?>(
               key: 'projectId',
               label: 'Project (optional)',
               options: [
                 const ModuleOption<String?>(
                   value: null,
                   label: 'None (business-wide)',
                 ),
                 ...projects,
               ],
               helperText: 'Leave unset for overhead or general movements',
             );

  static const direction = SelectFieldSpec<CashDirectionView>(
    key: 'direction',
    label: 'Direction',
    required: true,
    options: [
      ModuleOption(value: CashDirectionView.inflow, label: 'Inflow'),
      ModuleOption(value: CashDirectionView.outflow, label: 'Outflow'),
    ],
  );

  /// `ManualCashEntryRequestValidator`: greater than zero.
  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    unit: '₹',
    required: true,
    rule: NumberRule.positive,
    placeholder: '0',
  );

  /// `ManualCashEntryRequestValidator`: required, at most 300 characters.
  static const description = TextFieldSpec(
    key: 'description',
    label: 'Description',
    required: true,
    maxLength: 300,
    fullWidth: true,
    placeholder: 'For example, bank charges or interest',
  );

  static const note =
      'Record only real cash or bank movements, such as bank charges or '
      'interest. Receipts and payments from other modules are posted there.';

  final SelectFieldSpec<String> account;
  final DateFieldSpec entryDate;
  final SelectFieldSpec<String?>? project;

  List<RecordFieldSpec<Object?>> get fields => [
    direction,
    entryDate,
    account,
    amount,
    description,
    ?project,
  ];

  /// Today's date and the default account, as a starting point.
  RecordFormValues initialValues({
    required DateTime today,
    String? defaultAccountId,
  }) => const RecordFormValues.empty()
      .set(entryDate, DateOnly.from(today))
      .set(account, defaultAccountId);
}
