import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';

// Shared because the projects module and the client profile both open this
// form (F15). `shared/` may import a feature's domain types only.

/// Field specs of the Add/Edit project form (React `modules.projects`
/// `formFields`, adjusted to `ProjectRequest` and its validator). Keys are
/// the API field names, so server field errors land on the right input.
abstract final class ProjectFormFields {
  static SelectFieldSpec<String> client(List<ClientOption> clients) =>
      SelectFieldSpec<String>(
        key: 'clientId',
        label: 'Client owner',
        required: true,
        fullWidth: true,
        helperText: 'Each project has one client owner.',
        options: [
          for (final c in clients) ModuleOption(value: c.id, label: c.name),
        ],
      );

  /// The owner shown locked when editing; a project never changes client.
  static const clientLocked = TextFieldSpec(
    key: 'clientName',
    label: 'Client owner',
    readOnly: true,
    fullWidth: true,
  );

  static const name = TextFieldSpec(
    key: 'name',
    label: 'Project name',
    required: true,
    placeholder: 'e.g. Greenfield Residence',
    maxLength: 200,
  );

  static const category = SelectFieldSpec<ProjectCategory>(
    key: 'category',
    label: 'Category',
    required: true,
    options: [
      ModuleOption(value: ProjectCategory.newBuilding, label: 'New building'),
      ModuleOption(value: ProjectCategory.renovation, label: 'Renovation'),
      ModuleOption(value: ProjectCategory.alteration, label: 'Alteration'),
    ],
  );

  /// Closed is not offered: projects close by finalizing a settlement.
  static const status = SelectFieldSpec<ProjectStatus>(
    key: 'status',
    label: 'Status',
    required: true,
    helperText: 'Projects close by finalizing a settlement.',
    options: [
      ModuleOption(value: ProjectStatus.planned, label: 'Planned'),
      ModuleOption(value: ProjectStatus.active, label: 'Active'),
      ModuleOption(value: ProjectStatus.onHold, label: 'On hold'),
    ],
  );

  static const siteAddress = TextFieldSpec(
    key: 'siteAddress',
    label: 'Site address',
    placeholder: 'Address or area',
    maxLength: 500,
    fullWidth: true,
  );

  static const place = TextFieldSpec(
    key: 'place',
    label: 'Place',
    placeholder: 'City or locality',
    maxLength: 200,
  );

  static const groundFloorSqft = NumberFieldSpec(
    key: 'groundFloorSqft',
    label: 'Ground floor area',
    unit: 'sq ft',
    placeholder: '0',
    helperText: 'Leave blank for 0.',
  );

  static const firstFloorSqft = NumberFieldSpec(
    key: 'firstFloorSqft',
    label: 'First floor area',
    unit: 'sq ft',
    placeholder: '0',
    helperText: 'Leave blank for 0.',
  );

  static const totalSqftOverride = NumberFieldSpec(
    key: 'totalSqftOverride',
    label: 'Total area',
    unit: 'sq ft',
    placeholder: 'Ground + first floor',
    helperText:
        'Leave blank to use ground + first floor. Only an owner or '
        'administrator can override it.',
  );

  static const designerName = TextFieldSpec(
    key: 'designerName',
    label: 'Designer',
    maxLength: 200,
  );

  static const contractorName = TextFieldSpec(
    key: 'contractorName',
    label: 'Contractor',
    maxLength: 200,
  );

  static final startDate = DateFieldSpec(key: 'startDate', label: 'Start date');

  static final endDate = DateFieldSpec(
    key: 'endDate',
    label: 'Target date',
    helperText: 'On or after the start date.',
  );

  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes',
    maxLength: 2000,
  );

  static List<RecordFieldSpec<Object?>> _common() => [
    name,
    category,
    status,
    siteAddress,
    place,
    groundFloorSqft,
    firstFloorSqft,
    totalSqftOverride,
    designerName,
    contractorName,
    startDate,
    endDate,
    notes,
  ];

  /// Fields for Add project, with the client select first.
  static List<RecordFieldSpec<Object?>> forCreate(List<ClientOption> clients) =>
      [client(clients), ..._common()];

  /// Fields for Edit project, with the owner locked.
  static List<RecordFieldSpec<Object?>> forEdit() => [
    clientLocked,
    ..._common(),
  ];

  /// Initial values for Add project; [clientId] preselects the owner when
  /// the form was opened from a client.
  static RecordFormValues initialForCreate({String? clientId}) =>
      const RecordFormValues.empty()
          .set(status, ProjectStatus.active)
          .set<String>(client(const []), clientId);

  /// Initial values for Edit project. A total that was not overridden is
  /// left blank, so the server keeps deriving it from the floors.
  static RecordFormValues initialForEdit(Project p) =>
      const RecordFormValues.empty()
          .set(clientLocked, p.clientName)
          .set(name, p.name)
          .set(
            category,
            p.category == ProjectCategory.unknown ? null : p.category,
          )
          .set(
            status,
            p.status == ProjectStatus.unknown ? null : p.status,
          )
          .set(siteAddress, p.siteAddress)
          .set(place, p.place)
          .set(groundFloorSqft, p.groundFloorSqft)
          .set(firstFloorSqft, p.firstFloorSqft)
          .set(totalSqftOverride, p.totalSqftOverridden ? p.totalSqft : null)
          .set(designerName, p.designerName)
          .set(contractorName, p.contractorName)
          .set(startDate, p.startDate)
          .set(endDate, p.endDate)
          .set(notes, p.notes);

  /// The owner chosen on the Add form.
  static String? clientIdOf(RecordFormValues values) =>
      values.get(client(const []));

  /// Builds the request from the form. Required fields are guaranteed by the
  /// form's validation; blank areas are sent as 0, as the API requires a
  /// number.
  static ProjectDraft draftOf(RecordFormValues values) => ProjectDraft(
    name: values.get(name) ?? '',
    category: values.get(category) ?? ProjectCategory.newBuilding,
    status: values.get(status) ?? ProjectStatus.active,
    siteAddress: values.get(siteAddress),
    place: values.get(place),
    groundFloorSqft: values.get(groundFloorSqft) ?? Decimal.zero,
    firstFloorSqft: values.get(firstFloorSqft) ?? Decimal.zero,
    totalSqftOverride: values.get(totalSqftOverride),
    designerName: values.get(designerName),
    contractorName: values.get(contractorName),
    startDate: values.get(startDate),
    endDate: values.get(endDate),
    notes: values.get(notes),
  );

  /// Status label used in the confirmation copy.
  static String statusLabel(ProjectStatus s) => s.label;
}
