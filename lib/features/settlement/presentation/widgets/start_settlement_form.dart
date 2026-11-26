import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';

/// "Start settlement" (API `CreateSettlementRequest`): saves a draft
/// snapshot that the server calculates. The project and client are
/// inherited and locked, as the workspace-launched form in the prototype.
///
/// The prototype's "Certificate preview" choice is not asked: the API issues
/// one certificate on finalize.
final class StartSettlementForm {
  StartSettlementForm()
    : settlementDate = DateFieldSpec(
        key: 'settlementDate',
        label: 'Settlement date',
        helperText: 'Today when left blank',
      );

  static const project = TextFieldSpec(
    key: 'projectName',
    label: 'Owned project',
    readOnly: true,
  );

  static const client = TextFieldSpec(
    key: 'clientName',
    label: 'Client owner',
    readOnly: true,
  );

  /// `CreateSettlementRequestValidator`: at most 2000 characters.
  static const notes = TextAreaFieldSpec(
    key: 'notes',
    label: 'Notes and source exceptions',
    maxLength: 2000,
    placeholder: 'Resolve source records upstream; do not override the total.',
  );

  static const note =
      'The server calculates this snapshot from approved and posted records. '
      'Saving supersedes any earlier draft for this project. It does not '
      'close the project; finalizing does.';

  final DateFieldSpec settlementDate;

  List<RecordFieldSpec<Object?>> get fields => [
    project,
    client,
    settlementDate,
    notes,
  ];

  RecordFormValues initialValues({
    required SettlementProjectViewData project,
    required DateTime today,
  }) => const RecordFormValues.empty()
      .set(StartSettlementForm.project, project.name)
      .set(client, project.clientName)
      .set(settlementDate, DateOnly.from(today));
}
