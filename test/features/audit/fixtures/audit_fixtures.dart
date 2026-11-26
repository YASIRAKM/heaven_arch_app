import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';

/// The first event of `GET /api/v1/audit` in
/// `HeavenArchitecture/docs/api/api-examples.json`.
Json reopenedJson() => {
  'id': '8a2eaa7d-2597-49ae-914f-e65dd91a86df',
  'atUtc': '2026-10-26T18:28:02.600091Z',
  'actorUserId': '11111111-1111-4111-8111-111111111111',
  'actorName': 'Heaven Architecture Owner',
  'action': 'project.reopened',
  'entityType': 'Project',
  'entityId': '70b27364-8028-4379-9020-30ca5a48c4ce',
  'beforeJson':
      '{"status":4,"closedBySettlementId":"963a512c-9054-4cba-8074-822d2e225c73"}',
  'afterJson': '{"status":2}',
  'reason': 'Client requested extra work',
  'traceId': '00-1665f74419c3077ac101dbf7138e61e0-7888f5c455471904-00',
};

/// The second example event, with null reason.
Json closedJson() => {
  'id': 'f32e4518-0304-45a1-99fe-26e2b226733d',
  'atUtc': '2026-10-26T18:28:02.1997Z',
  'actorUserId': '11111111-1111-4111-8111-111111111111',
  'actorName': 'Heaven Architecture Owner',
  'action': 'project.closed',
  'entityType': 'Project',
  'entityId': '70b27364-8028-4379-9020-30ca5a48c4ce',
  'beforeJson': '{"status":"Open"}',
  'afterJson':
      '{"status":4,"settlementId":"963a512c-9054-4cba-8074-822d2e225c73"}',
  'reason': null,
  'traceId': '00-00230e300117063dbb6381e785c2bbbe-c047d40bdecb9f88-00',
};

final reopened = AuditEvent(
  id: '8a2eaa7d-2597-49ae-914f-e65dd91a86df',
  atUtc: DateTime.parse('2026-10-26T18:28:02.600091Z'),
  actorUserId: '11111111-1111-4111-8111-111111111111',
  actorName: 'Heaven Architecture Owner',
  action: 'project.reopened',
  entityType: 'Project',
  entityId: '70b27364-8028-4379-9020-30ca5a48c4ce',
  beforeJson:
      '{"status":4,"closedBySettlementId":"963a512c-9054-4cba-8074-822d2e225c73"}',
  afterJson: '{"status":2}',
  reason: 'Client requested extra work',
  traceId: '00-1665f74419c3077ac101dbf7138e61e0-7888f5c455471904-00',
);

Paged<AuditEvent> pageOf(
  List<AuditEvent> items, {
  int page = 1,
  int pages = 1,
}) => Paged(
  items: items,
  page: page,
  pageSize: 25,
  totalCount: items.length,
  totalPages: pages,
);

Json pagedEnvelope(List<Json> items) => {
  'data': items,
  'meta': {'page': 1, 'pageSize': 20, 'totalCount': 23, 'totalPages': 2},
};
