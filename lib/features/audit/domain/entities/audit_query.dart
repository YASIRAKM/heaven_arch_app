import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

part 'audit_query.freezed.dart';

/// Filters for `GET /audit` (`AuditQuery` in `AuditQueryService.cs`).
///
/// * [entityType] and [entityId] match exactly.
/// * [action] matches as a prefix on the server (`project.` finds
///   `project.closed` and `project.reopened`).
/// * [fromUtc] and [toUtc] are inclusive bounds on the event time, in UTC.
@freezed
abstract class AuditQuery with _$AuditQuery {
  const factory AuditQuery({
    @Default(PageRequest()) PageRequest page,
    String? entityType,
    String? entityId,
    String? action,
    DateTime? fromUtc,
    DateTime? toUtc,
  }) = _AuditQuery;
}
