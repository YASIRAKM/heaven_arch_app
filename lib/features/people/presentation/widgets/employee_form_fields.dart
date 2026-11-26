import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';
import 'package:heavens_architecture/features/people/domain/validation/employee_draft_validator.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_display.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The add/edit employee form. Fields follow `EmployeeRequest`; the React
/// form's labels are kept where the API has the same field. Keys are the API
/// field names so server errors land on the right input.
abstract final class EmployeeFormFields {
  static const fullName = TextFieldSpec(
    key: 'fullName',
    label: 'Full name',
    required: true,
    kind: TextFieldKind.name,
    maxLength: EmployeeDraftValidator.maxFullName,
  );
  static const role = TextFieldSpec(
    key: 'role',
    label: 'Role / designation',
    placeholder: 'e.g. Mason',
    maxLength: EmployeeDraftValidator.maxRole,
  );
  static const phone = TextFieldSpec(
    key: 'phone',
    label: 'Phone',
    kind: TextFieldKind.phone,
    maxLength: EmployeeDraftValidator.maxPhone,
  );
  static const email = TextFieldSpec(
    key: 'email',
    label: 'Email',
    kind: TextFieldKind.email,
    maxLength: EmployeeDraftValidator.maxEmail,
  );
  static final joiningDate = DateFieldSpec(
    key: 'joiningDate',
    label: 'Joining date',
    required: true,
  );
  static final wageType = SelectFieldSpec<WageType>(
    key: 'wageType',
    label: 'Wage type',
    required: true,
    options: [
      for (final type in [WageType.daily, WageType.monthly])
        ModuleOption(value: type, label: type.label),
    ],
  );
  static const dailyRate = NumberFieldSpec(
    key: 'dailyRate',
    label: 'Daily wage',
    unit: '₹ / day',
    helperText: 'Required for a daily-wage employee.',
  );
  static const monthlySalary = NumberFieldSpec(
    key: 'monthlySalary',
    label: 'Monthly salary',
    unit: '₹ / month',
    helperText: 'Required for a monthly employee.',
  );
  static const hourlyOtRate = NumberFieldSpec(
    key: 'hourlyOtRate',
    label: 'Overtime rate per hour',
    unit: '₹ / hour',
  );
  static const shiftOtRate = NumberFieldSpec(
    key: 'shiftOtRate',
    label: 'Overtime rate per shift',
    unit: '₹ / shift',
  );
  static const isActive = SelectFieldSpec<bool>(
    key: 'isActive',
    label: 'Status',
    required: true,
    options: [
      ModuleOption(value: true, label: 'Active'),
      ModuleOption(value: false, label: 'Inactive'),
    ],
    helperText:
        'Inactive keeps attendance history visible. Archiving hides it.',
  );
  static const payeeDetails = TextFieldSpec(
    key: 'payeeDetails',
    label: 'Payee details',
    placeholder: 'UPI id or bank reference',
    maxLength: EmployeeDraftValidator.maxPayeeDetails,
  );
  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: EmployeeDraftValidator.maxNotes,
  );

  static List<RecordFieldSpec<Object?>> get all => [
    fullName,
    role,
    phone,
    email,
    joiningDate,
    wageType,
    dailyRate,
    monthlySalary,
    hourlyOtRate,
    shiftOtRate,
    isActive,
    payeeDetails,
    notes,
  ];

  /// New employees start active on a daily wage, as most crew are.
  static RecordFormValues initialForNew() => const RecordFormValues.empty()
      .set(wageType, WageType.daily)
      .set(isActive, true);

  static RecordFormValues initialFrom(Employee employee) =>
      const RecordFormValues.empty()
          .set(fullName, employee.fullName)
          .set(role, employee.role)
          .set(phone, employee.phone)
          .set(email, employee.email)
          .set(joiningDate, employee.joiningDate)
          .set(
            wageType,
            employee.wageType == WageType.unknown ? null : employee.wageType,
          )
          .set(dailyRate, employee.dailyRate)
          .set(monthlySalary, employee.monthlySalary)
          .set(hourlyOtRate, employee.hourlyOtRate)
          .set(shiftOtRate, employee.shiftOtRate)
          .set(isActive, employee.isActive)
          .set(payeeDetails, employee.payeeDetails)
          .set(notes, employee.notes);

  /// The draft to send. Blank amounts are sent as zero, which the API
  /// accepts for the rate the wage type does not use.
  static EmployeeDraft toDraft(RecordFormValues values) => EmployeeDraft(
    fullName: values.get(fullName) ?? '',
    role: values.get(role),
    phone: values.get(phone),
    email: values.get(email),
    // Required fields: the form does not submit without them.
    joiningDate: values.get(joiningDate)!,
    wageType: values.get(wageType) ?? WageType.unknown,
    dailyRate: values.get(dailyRate) ?? Decimal.zero,
    monthlySalary: values.get(monthlySalary) ?? Decimal.zero,
    hourlyOtRate: values.get(hourlyOtRate) ?? Decimal.zero,
    shiftOtRate: values.get(shiftOtRate) ?? Decimal.zero,
    isActive: values.get(isActive) ?? true,
    payeeDetails: values.get(payeeDetails),
    notes: values.get(notes),
  );
}
