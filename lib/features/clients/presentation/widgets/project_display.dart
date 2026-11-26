import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/shared/projects/project_form.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

// Both "Add project" entry points share one form and one set of labels from
// `shared/projects/` (F15).

/// Project labels shown on a client profile, named as the Projects module
/// names them.
extension OwnedProjectLabels on Project {
  String get categoryLabel => category.label;
  String get statusLabel => status.label;
  StatusTone get statusTone => status.tone;
}

/// The Add project form opened from a client profile: the Projects form
/// with the owner inherited and locked.
abstract final class ClientProjectForm {
  static List<RecordFieldSpec<Object?>> fields() => ProjectFormFields.forEdit();

  /// The locked owner shows [client]'s name; status starts Active, as on
  /// the Projects form.
  static RecordFormValues initialValues(Client client) =>
      const RecordFormValues.empty()
          .set(ProjectFormFields.clientLocked, client.name)
          .set(ProjectFormFields.status, ProjectStatus.active);

  static ProjectDraft draftOf(RecordFormValues values) =>
      ProjectFormFields.draftOf(values);
}
