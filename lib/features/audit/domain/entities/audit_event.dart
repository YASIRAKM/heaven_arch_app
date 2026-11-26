import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_event.freezed.dart';

/// One audit record (`AuditEventDto` in `Features/Audit/AuditQueryService.cs`).
///
/// [beforeJson] and [afterJson] are the raw JSON snapshots the server stored.
/// Their shape differs per action and is not a contract, so they are shown
/// as text and never parsed for business meaning.
@freezed
abstract class AuditEvent with _$AuditEvent {
  const factory AuditEvent({
    required String id,
    required DateTime atUtc,
    required String action,
    required String entityType,
    required String entityId,
    String? actorUserId,
    String? actorName,
    String? beforeJson,
    String? afterJson,
    String? reason,
    String? traceId,
  }) = _AuditEvent;
}
