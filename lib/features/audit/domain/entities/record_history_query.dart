import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

part 'record_history_query.freezed.dart';

/// The audit history of one record, for any feature that shows a
/// "History" section (a project, a bill, an attendance correction).
///
/// [entityType] is the server's entity name as it appears in audit events
/// (`Project`, `Business`, `UserBusinessMembership`); [entityId] is the
/// record's id.
@freezed
abstract class RecordHistoryQuery with _$RecordHistoryQuery {
  const factory RecordHistoryQuery({
    required String entityType,
    required String entityId,
    @Default(PageRequest()) PageRequest page,
  }) = _RecordHistoryQuery;
}
