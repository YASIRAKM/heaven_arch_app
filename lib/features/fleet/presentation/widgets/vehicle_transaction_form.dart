import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_enums.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_lookup_option.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/fleet_params.dart';
import 'package:heavens_architecture/features/fleet/domain/entities/vehicle_transaction.dart';
import 'package:heavens_architecture/features/fleet/presentation/fleet_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The "Record trip / cost" form (React `modules.ts` fleet `formFields`,
/// UX 4.6 entry fields), in the shape of `VehicleTransactionRequest`.
///
/// React's "Trip income" and "Rental income" are one API direction
/// (`Income`); the trip or rental note goes in the description.
final class VehicleTransactionForm {
  VehicleTransactionForm({
    required List<FleetLookupOption> vehicles,
    required List<FleetLookupOption> projects,
    required List<FleetLookupOption> cashAccounts,
    this.lockedVehicleId,
    String lockedVehicleLabel = 'This vehicle',
    this.existing,
  }) : vehicle = SelectFieldSpec<String>(
         key: 'vehicleId',
         label: 'Vehicle',
         required: true,
         readOnly: lockedVehicleId != null,
         options: [
           for (final v in vehicles)
             ModuleOption(value: v.id, label: _label(v)),
           // The lists hold the first page only; a dropdown must contain its
           // current value, so a record outside it is kept by id.
           if (lockedVehicleId != null &&
               vehicles.every((v) => v.id != lockedVehicleId))
             ModuleOption(value: lockedVehicleId, label: lockedVehicleLabel),
         ],
       ),
       project = SelectFieldSpec<String?>(
         key: 'projectId',
         label: 'Client / project (optional)',
         placeholder: 'Not allocated',
         helperText: 'A cost allocated to a project also debits it.',
         options: [
           const ModuleOption<String?>(value: null, label: 'Not allocated'),
           for (final p in projects)
             ModuleOption<String?>(value: p.id, label: _label(p)),
           if (existing?.projectId case final id?
               when projects.every((p) => p.id != id))
             ModuleOption<String?>(value: id, label: 'Current project'),
         ],
       ),
       cashAccount = SelectFieldSpec<String?>(
         key: 'cashAccountId',
         label: 'Cash or bank account',
         placeholder: 'Default account',
         options: [
           const ModuleOption<String?>(value: null, label: 'Default account'),
           for (final a in cashAccounts)
             ModuleOption<String?>(value: a.id, label: _label(a)),
           if (existing != null &&
               cashAccounts.every((a) => a.id != existing.cashAccountId))
             ModuleOption<String?>(
               value: existing.cashAccountId,
               label: 'Current account',
             ),
         ],
       );

  /// Set when the form opens from a vehicle's detail page.
  final String? lockedVehicleId;

  /// The entry being corrected; null for a new entry.
  final VehicleTransaction? existing;

  final SelectFieldSpec<String> vehicle;
  final SelectFieldSpec<String?> project;
  final SelectFieldSpec<String?> cashAccount;

  static final direction = SelectFieldSpec<VehicleTransactionDirection>(
    key: 'direction',
    label: 'Entry type',
    required: true,
    options: [
      for (final d in VehicleTransactionDirection.values)
        if (d != VehicleTransactionDirection.unknown)
          ModuleOption(value: d, label: d.label),
    ],
  );
  static final category = SelectFieldSpec<VehicleTransactionCategory>(
    key: 'category',
    label: 'Category',
    required: true,
    helperText: 'Income entries use Income; costs use any other category.',
    options: [
      for (final c in VehicleTransactionCategory.values)
        if (c != VehicleTransactionCategory.unknown)
          ModuleOption(value: c, label: c.label),
    ],
  );
  static final date = DateFieldSpec(
    key: 'transactionDate',
    label: 'Date',
    required: true,
  );
  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    required: true,
    unit: '₹',
    rule: NumberRule.positive,
  );
  static final mode = SelectFieldSpec<PaymentMode>(
    key: 'mode',
    label: 'Payment mode',
    required: true,
    options: [
      for (final m in PaymentMode.values)
        if (m != PaymentMode.unknown) ModuleOption(value: m, label: m.label),
    ],
  );
  static const description = TextAreaFieldSpec(
    key: 'description',
    label: 'Description / source',
    maxLength: 1000,
  );

  List<RecordFieldSpec<Object?>> get fields => [
    vehicle,
    direction,
    category,
    date,
    amount,
    mode,
    cashAccount,
    project,
    description,
  ];

  /// A new entry starts as a cash vehicle cost; a correction starts from the
  /// saved entry.
  RecordFormValues initialValues({
    VehicleTransaction? existing,
    DateTime? today,
  }) {
    final base = const RecordFormValues.empty().set(vehicle, lockedVehicleId);
    if (existing == null) {
      return base
          .set(direction, VehicleTransactionDirection.expense)
          .set(mode, PaymentMode.cash)
          .set(date, today);
    }
    return base
        .set(vehicle, existing.vehicleId)
        .set(direction, existing.direction)
        .set(category, existing.category)
        .set(date, existing.transactionDate)
        .set(amount, existing.amount)
        .set(mode, existing.mode)
        .set(cashAccount, existing.cashAccountId)
        .set(project, existing.projectId)
        .set(description, existing.description);
  }

  /// The vehicle the entry is for.
  String? vehicleIdOf(RecordFormValues values) => values.get(vehicle);

  VehicleTransactionDraft toDraft(RecordFormValues values) =>
      VehicleTransactionDraft(
        transactionDate: values.get(date) ?? DateTime.utc(1),
        direction: values.get(direction) ?? VehicleTransactionDirection.unknown,
        category: values.get(category) ?? VehicleTransactionCategory.unknown,
        amount: values.get(amount) ?? Decimal.zero,
        mode: values.get(mode) ?? PaymentMode.unknown,
        projectId: values.get<String?>(project),
        cashAccountId: values.get<String?>(cashAccount),
        // The form has no attachment input yet; a correction keeps the saved
        // one, because the PUT replaces every field.
        attachmentId: existing?.attachmentId,
        description: values.get(description),
      );

  static String _label(FleetLookupOption option) {
    final detail = option.detail;
    return detail == null || detail.isEmpty
        ? option.name
        : '${option.name} · $detail';
  }
}
