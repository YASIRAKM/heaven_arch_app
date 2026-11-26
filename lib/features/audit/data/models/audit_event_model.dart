import 'package:heavens_architecture/core/json/json_read.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';

/// Wire form of `AuditEventDto(Id, AtUtc, ActorUserId, ActorName, Action,
/// EntityType, EntityId, BeforeJson, AfterJson, Reason, TraceId)`.
final class AuditEventModel {
  const AuditEventModel({
    required this.id,
    required this.atUtc,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.actorUserId,
    this.actorName,
    this.beforeJson,
    this.afterJson,
    this.reason,
    this.traceId,
  });

  factory AuditEventModel.fromJson(Json json) => AuditEventModel(
    id: json.str('id'),
    atUtc: json.utc('atUtc'),
    actorUserId: json.strOrNull('actorUserId'),
    actorName: json.strOrNull('actorName'),
    action: json.str('action'),
    entityType: json.str('entityType'),
    entityId: json.str('entityId'),
    beforeJson: json.strOrNull('beforeJson'),
    afterJson: json.strOrNull('afterJson'),
    reason: json.strOrNull('reason'),
    traceId: json.strOrNull('traceId'),
  );

  final String id;
  final DateTime atUtc;
  final String? actorUserId;
  final String? actorName;
  final String action;
  final String entityType;
  final String entityId;
  final String? beforeJson;
  final String? afterJson;
  final String? reason;
  final String? traceId;

  Json toJson() => {
    'id': id,
    'atUtc': const UtcDateTimeConverter().toJson(atUtc),
    'actorUserId': actorUserId,
    'actorName': actorName,
    'action': action,
    'entityType': entityType,
    'entityId': entityId,
    'beforeJson': beforeJson,
    'afterJson': afterJson,
    'reason': reason,
    'traceId': traceId,
  };

  AuditEvent toEntity() => AuditEvent(
    id: id,
    atUtc: atUtc,
    actorUserId: actorUserId,
    actorName: actorName,
    action: action,
    entityType: entityType,
    entityId: entityId,
    beforeJson: beforeJson,
    afterJson: afterJson,
    reason: reason,
    traceId: traceId,
  );
}
