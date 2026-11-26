import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/attendance/presentation/models/attendance_quick_entry_draft.dart';

/// Quick entry's screen state: the user's input, the errors found before
/// sending, and which employee each row of the last request was for, so the
/// server's `records[i].field` errors land on the right row.
@immutable
final class AttendanceQuickEntryState {
  const AttendanceQuickEntryState({
    this.draft = const AttendanceQuickEntryDraft(),
    this.localErrors = const {},
    this.sentEmployeeIds = const [],
    this.dismissedServerErrors = const {},
    this.generation = 0,
  });

  final AttendanceQuickEntryDraft draft;

  /// Errors found before any call, keyed like
  /// [AttendanceQuickEntryDraft.errorKey].
  final Map<String, String> localErrors;

  /// `records[i]` of the last request was for `sentEmployeeIds[i]`.
  final List<String> sentEmployeeIds;

  /// Server error keys the user has since edited; hidden until the next
  /// save, so a corrected field stops showing the old message.
  final Set<String> dismissedServerErrors;

  /// Bumped when the rows are emptied, so text fields start again empty.
  final int generation;

  /// The errors to show: the server's (mapped to rows) that the user has not
  /// edited since, then the local ones.
  Map<String, String> errors(Map<String, String> serverFields) => {
    for (final MapEntry(:key, :value)
        in AttendanceQuickEntryDraft.rowErrorsFromServer(
          serverFields,
          sentEmployeeIds,
        ).entries)
      if (!dismissedServerErrors.contains(key)) key: value,
    ...localErrors,
  };

  AttendanceQuickEntryState copyWith({
    AttendanceQuickEntryDraft? draft,
    Map<String, String>? localErrors,
    List<String>? sentEmployeeIds,
    Set<String>? dismissedServerErrors,
    int? generation,
  }) => AttendanceQuickEntryState(
    draft: draft ?? this.draft,
    localErrors: localErrors ?? this.localErrors,
    sentEmployeeIds: sentEmployeeIds ?? this.sentEmployeeIds,
    dismissedServerErrors: dismissedServerErrors ?? this.dismissedServerErrors,
    generation: generation ?? this.generation,
  );

  /// Marks [key] as edited: its local error goes, and a server error with
  /// that key is hidden until the next save.
  AttendanceQuickEntryState edited(
    String key,
    AttendanceQuickEntryDraft next,
  ) => copyWith(
    draft: next,
    localErrors: localErrors.containsKey(key)
        ? (Map.of(localErrors)..remove(key))
        : localErrors,
    dismissedServerErrors: {...dismissedServerErrors, key},
  );

  @override
  bool operator ==(Object other) =>
      other is AttendanceQuickEntryState &&
      other.draft == draft &&
      mapEquals(other.localErrors, localErrors) &&
      listEquals(other.sentEmployeeIds, sentEmployeeIds) &&
      setEquals(other.dismissedServerErrors, dismissedServerErrors) &&
      other.generation == generation;

  @override
  int get hashCode => Object.hash(
    draft,
    Object.hashAllUnordered(
      localErrors.entries.map((e) => Object.hash(e.key, e.value)),
    ),
    Object.hashAll(sentEmployeeIds),
    Object.hashAllUnordered(dismissedServerErrors),
    generation,
  );
}
