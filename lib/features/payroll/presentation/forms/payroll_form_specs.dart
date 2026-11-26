import 'package:heavens_architecture/features/payroll/domain/calculations/payroll_week.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/presentation/models/payroll_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// Field specs for the payroll forms. Keys are the API field names, so
/// server `fields` errors land on the right input. Limits mirror the
/// FluentValidation rules in `PayrollContracts.cs`; the server still decides.
abstract final class PayrollFormSpecs {
  // ---- Generate (GeneratePayrollRequest) ----

  /// How many resolved weeks the generate form offers, newest first.
  static const weekChoices = 12;

  /// Weeks resolved with the business convention (a labelled preview of
  /// `WeekBoundaries`), so the user sees inclusive dates before generating.
  /// [include] adds a handed-over week that falls outside the recent range.
  static SelectFieldSpec<DateTime> week({
    required PayrollWeekDay startsOn,
    required DateTime today,
    DateTime? include,
  }) {
    final current = PayrollWeek.startOf(today, startsOn);
    final starts = <DateTime>[
      if (current != null)
        for (var i = 0; i < weekChoices; i++)
          DateTime.utc(current.year, current.month, current.day - 7 * i),
    ];
    final extra = include == null
        ? null
        : PayrollWeek.startOf(include, startsOn);
    if (extra != null && !starts.contains(extra)) starts.add(extra);
    return SelectFieldSpec<DateTime>(
      key: 'weekStart',
      label: 'Week',
      required: true,
      fullWidth: true,
      helperText:
          'Weeks start on ${startsOn.label}; dates are inclusive. The server '
          'confirms the week when the run is generated.',
      options: [
        for (final start in starts)
          ModuleOption(
            value: start,
            label:
                PayrollFormat.week(start, PayrollWeek.endOf(start)) +
                (start == current ? ' · current week' : ''),
          ),
      ],
    );
  }

  static SelectFieldSpec<String> generateEmployee(
    List<PayrollEmployeeOption> employees,
  ) => SelectFieldSpec<String>(
    key: 'employeeIds',
    label: 'Only this employee',
    placeholder: 'All active employees',
    helperText: 'Leave empty to include every active employee.',
    options: _employeeOptions(employees),
  );

  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 1000,
  );

  // ---- Mark paid (MarkPaidRequest) ----

  static final paidDate = DateFieldSpec(
    key: 'paidDate',
    label: 'Paid on',
    helperText: "Leave empty to use today's date in the business time zone.",
  );

  static const mode = SelectFieldSpec<PayrollPaymentMode>(
    key: 'mode',
    label: 'Payment method',
    required: true,
    options: [
      ModuleOption(value: PayrollPaymentMode.bank, label: 'Bank transfer'),
      ModuleOption(value: PayrollPaymentMode.upi, label: 'UPI'),
      ModuleOption(value: PayrollPaymentMode.cheque, label: 'Cheque'),
      ModuleOption(value: PayrollPaymentMode.cash, label: 'Cash'),
    ],
  );

  /// Active accounts only; the server rejects an inactive one.
  static SelectFieldSpec<String> cashAccount(
    List<PayrollCashAccount> accounts, {
    String? unavailableReason,
  }) => SelectFieldSpec<String>(
    key: 'cashAccountId',
    label: 'Paid from account',
    placeholder: 'Default account',
    helperText:
        unavailableReason ??
        'Leave empty to use the default account. The net pay is recorded as '
            'a cashbook outflow from this account.',
    options: [
      for (final account in accounts)
        if (account.isActive)
          ModuleOption(
            value: account.id,
            label: account.isDefault
                ? '${account.name} · default'
                : account.name,
          ),
    ],
  );

  static const paymentReference = TextFieldSpec(
    key: 'paymentReference',
    label: 'Reference',
    placeholder: 'UTR, cheque or UPI reference',
    maxLength: 200,
  );

  // ---- Cancel payment (CancelPaymentRequest) ----

  static const cancelReason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason',
    required: true,
    maxLength: 500,
  );

  // ---- Deduction (PayrollDeductionRequest) ----

  /// Read-only when editing: the server refuses to move a deduction to
  /// another employee.
  static SelectFieldSpec<String> deductionEmployee(
    List<PayrollEmployeeOption> employees, {
    bool readOnly = false,
  }) => SelectFieldSpec<String>(
    key: 'employeeId',
    label: 'Employee',
    required: true,
    readOnly: readOnly,
    options: _employeeOptions(employees),
  );

  static final deductionDate = DateFieldSpec(
    key: 'deductionDate',
    label: 'Deduction date',
    required: true,
    helperText: 'Applied to the payroll week that contains this date.',
  );

  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    unit: '₹',
    required: true,
    rule: NumberRule.positive,
  );

  static const deductionReason = TextFieldSpec(
    key: 'reason',
    label: 'Reason',
    required: true,
    maxLength: 500,
    fullWidth: true,
  );

  /// No default: whether a deduction starts approved is not specified, so
  /// the user chooses.
  static const isApproved = SelectFieldSpec<bool>(
    key: 'isApproved',
    label: 'Approval',
    required: true,
    helperText:
        'Only approved deductions are applied when a week is generated.',
    options: [
      ModuleOption(value: true, label: 'Approved'),
      ModuleOption(value: false, label: 'Not approved yet'),
    ],
  );

  static List<ModuleOption<String>> _employeeOptions(
    List<PayrollEmployeeOption> employees,
  ) => [
    for (final employee in employees)
      ModuleOption(
        value: employee.id,
        label: employee.role == null
            ? employee.fullName
            : '${employee.fullName} · ${employee.role}',
      ),
  ];
}
