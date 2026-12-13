import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/asset_expense.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_enums.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_lookup_option.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/equipment_params.dart';
import 'package:heavens_architecture/features/equipment/presentation/equipment_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

/// The "Add equipment", "Record overhead" and "Record site expense" forms
/// (React `modules.ts` equipment views, UX 4.7), in the shape of
/// `AssetExpenseRequest`. Keys are the request field names, so server field
/// errors land on the right input; limits are the validator's.
///
/// Equipment has no allocation (UX 4.7 equipment fields); an overhead may be
/// allocated to a project or a vehicle; a site expense must name a project.
final class AssetExpenseForm {
  AssetExpenseForm({
    required this.kind,
    required List<EquipmentLookupOption> projects,
    required List<EquipmentLookupOption> vehicles,
    required List<EquipmentLookupOption> vendors,
    required List<EquipmentLookupOption> cashAccounts,
    this.existing,
    this.initialProjectId,
    String? initialProjectName,
  }) : name = TextFieldSpec(
         key: 'name',
         label: kind == AssetExpenseKind.asset
             ? 'Equipment name'
             : 'Description',
         required: true,
         maxLength: 200,
       ),
       category = TextFieldSpec(
         key: 'category',
         label: kind == AssetExpenseKind.asset ? 'Category / type' : 'Category',
         required: true,
         maxLength: 100,
         helperText: kind == AssetExpenseKind.asset
             ? 'For example Small plant or Site equipment.'
             : 'For example Rent, Electricity, Repair or Other.',
       ),
       entryDate = DateFieldSpec(
         key: 'entryDate',
         label: kind == AssetExpenseKind.asset ? 'Purchase date' : 'Date',
         required: true,
       ),
       project = SelectFieldSpec<String?>(
         key: 'projectId',
         label: kind == AssetExpenseKind.siteExpense
             ? 'Project'
             : 'Allocate to project',
         required: kind == AssetExpenseKind.siteExpense,
         placeholder: kind == AssetExpenseKind.siteExpense
             ? 'Choose a project'
             : 'Not allocated',
         helperText: 'The project is debited with this amount.',
         options: [
           if (kind != AssetExpenseKind.siteExpense)
             const ModuleOption<String?>(value: null, label: 'Not allocated'),
           ..._options(
             projects,
             existing?.projectId ?? initialProjectId,
             initialProjectName ?? 'Current project',
           ),
         ],
       ),
       vehicle = SelectFieldSpec<String?>(
         key: 'vehicleId',
         label: 'Link to vehicle',
         placeholder: 'No vehicle',
         helperText: 'Kept for tracing; it does not change vehicle margin.',
         options: [
           const ModuleOption<String?>(value: null, label: 'No vehicle'),
           ..._options(vehicles, existing?.vehicleId, 'Current vehicle'),
         ],
       ),
       vendor = SelectFieldSpec<String?>(
         key: 'vendorId',
         label: 'Vendor',
         placeholder: 'No vendor',
         helperText: 'Required when the amount is owed to the vendor.',
         options: [
           const ModuleOption<String?>(value: null, label: 'No vendor'),
           ..._options(vendors, existing?.vendorId, 'Current vendor'),
         ],
       ),
       cashAccount = SelectFieldSpec<String?>(
         key: 'cashAccountId',
         label: 'Paid from account',
         placeholder: 'Default account',
         options: [
           const ModuleOption<String?>(value: null, label: 'Default account'),
           ..._options(
             cashAccounts,
             existing?.cashAccountId,
             'Current account',
           ),
         ],
       );

  final AssetExpenseKind kind;
  final AssetExpense? existing;
  final String? initialProjectId;

  final TextFieldSpec name;
  final TextFieldSpec category;
  final DateFieldSpec entryDate;
  final SelectFieldSpec<String?> project;
  final SelectFieldSpec<String?> vehicle;
  final SelectFieldSpec<String?> vendor;
  final SelectFieldSpec<String?> cashAccount;

  static const quantity = NumberFieldSpec(
    key: 'quantity',
    label: 'Quantity',
    required: true,
    rule: NumberRule.positive,
    scale: NumberFieldSpec.quantityScale,
  );
  static const amount = NumberFieldSpec(
    key: 'amount',
    label: 'Amount',
    required: true,
    unit: '₹',
    rule: NumberRule.positive,
  );
  static const vendorName = TextFieldSpec(
    key: 'vendorName',
    label: 'Vendor name (if not listed)',
    maxLength: 200,
  );
  static const condition = TextFieldSpec(
    key: 'condition',
    label: 'Condition / status',
    placeholder: 'Good, In use, Service due',
    maxLength: 100,
  );
  static const paidFrom = SelectFieldSpec<bool>(
    key: 'paidFromCashAccount',
    label: 'Payment',
    required: true,
    options: [
      ModuleOption(value: true, label: 'Paid from a cash or bank account'),
      ModuleOption(value: false, label: 'Owed to the vendor (on credit)'),
    ],
  );
  static final mode = SelectFieldSpec<ExpensePaymentMode?>(
    key: 'mode',
    label: 'Payment mode',
    placeholder: 'Not recorded',
    options: [
      const ModuleOption<ExpensePaymentMode?>(
        value: null,
        label: 'Not recorded',
      ),
      for (final m in ExpensePaymentMode.values)
        if (m != ExpensePaymentMode.unknown)
          ModuleOption<ExpensePaymentMode?>(value: m, label: m.label),
    ],
  );
  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 2000,
  );

  List<RecordFieldSpec<Object?>> get fields => [
    name,
    category,
    entryDate,
    quantity,
    amount,
    if (kind == AssetExpenseKind.asset) condition,
    paidFrom,
    cashAccount,
    mode,
    vendor,
    vendorName,
    if (kind != AssetExpenseKind.asset) project,
    if (kind == AssetExpenseKind.overhead) vehicle,
    notes,
  ];

  String get title => switch ((kind, existing == null)) {
    (AssetExpenseKind.asset, true) => 'Add equipment',
    (AssetExpenseKind.overhead, true) => 'Record overhead',
    (AssetExpenseKind.siteExpense, true) => 'Record site expense',
    (_, true) => 'Add record',
    (_, false) => 'Correct record',
  };

  RecordFormValues initialValues({DateTime? today}) {
    final record = existing;
    if (record == null) {
      return const RecordFormValues.empty()
          .set(entryDate, today)
          .set(quantity, Decimal.one)
          .set(paidFrom, true)
          .set(project, initialProjectId);
    }
    return const RecordFormValues.empty()
        .set(name, record.name)
        .set(category, record.category)
        .set(entryDate, record.entryDate)
        .set(quantity, record.quantity)
        .set(amount, record.amount)
        .set(condition, record.condition)
        .set(paidFrom, record.paidFromCashAccount)
        .set(cashAccount, record.cashAccountId)
        .set(mode, record.mode)
        .set(vendor, record.vendorId)
        .set(vendorName, record.vendorId == null ? record.vendorName : null)
        .set(project, record.projectId)
        .set(vehicle, record.vehicleId)
        .set(notes, record.notes);
  }

  /// Builds the request. Fields the form hides for this kind keep the saved
  /// record's values, so a correction never drops an allocation silently.
  AssetExpenseDraft toDraft(RecordFormValues values) {
    final record = existing;
    return AssetExpenseDraft(
      kind: kind,
      name: values.get(name) ?? '',
      category: values.get(category) ?? '',
      entryDate: values.get(entryDate) ?? DateTime.utc(1),
      quantity: values.get(quantity) ?? Decimal.zero,
      amount: values.get(amount) ?? Decimal.zero,
      paidFromCashAccount: values.get(paidFrom) ?? true,
      cashAccountId: values.get<String?>(cashAccount),
      mode: values.get<ExpensePaymentMode?>(mode),
      vendorId: values.get<String?>(vendor),
      vendorName: values.get(vendorName),
      condition: kind == AssetExpenseKind.asset
          ? values.get(condition)
          : record?.condition,
      projectId: kind == AssetExpenseKind.asset
          ? record?.projectId
          : values.get<String?>(project),
      vehicleId: kind == AssetExpenseKind.overhead
          ? values.get<String?>(vehicle)
          : record?.vehicleId,
      attachmentId: record?.attachmentId,
      notes: values.get(notes),
    );
  }

  /// A dropdown must contain its current value; the lists hold the first
  /// page only, so a saved id outside it is kept with [fallbackLabel].
  static List<ModuleOption<String?>> _options(
    List<EquipmentLookupOption> options,
    String? currentId,
    String fallbackLabel,
  ) => [
    for (final o in options)
      ModuleOption<String?>(
        value: o.id,
        label: o.detail == null || o.detail!.isEmpty
            ? o.name
            : '${o.name} · ${o.detail}',
      ),
    if (currentId != null && options.every((o) => o.id != currentId))
      ModuleOption<String?>(value: currentId, label: fallbackLabel),
  ];
}
