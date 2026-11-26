import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';

/// "Reopen project" (API `ReopenProjectRequest`, Owner only): the reason is
/// required and audited with the actor and time.
abstract final class ReopenProjectForm {
  /// `ReopenProjectRequestValidator`: required, at most 500 characters.
  static const reason = TextAreaFieldSpec(
    key: 'reason',
    label: 'Reason for reopening',
    required: true,
    maxLength: 500,
    placeholder: 'For example, client requested extra work',
  );

  static const note =
      'Reopening lets the project take new postings again. The finalized '
      'settlement and its certificate stay in the history. The reason is '
      'recorded in the audit log.';

  static const List<RecordFieldSpec<Object?>> fields = [reason];
}
