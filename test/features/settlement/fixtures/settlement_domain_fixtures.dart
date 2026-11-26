import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';

// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (GET settlement-preview, POST settlements/{id}/finalize) and the entities
// they map to. Test-only data.

const projectId = '70b27364-8028-4379-9020-30ca5a48c4ce';
const settlementId = '963a512c-9054-4cba-8074-822d2e225c73';
const rule =
    'Net = (approved quotations + approved variations) − client advances − '
    'prior settlements.';

Decimal d(String value) => Decimal.parse(value);

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

List<Map<String, dynamic>> quotationsJson() => [
  {
    'id': '8efe3def-f1eb-47cf-b784-ae8602329a3d',
    'quotationNumber': 'QT-2026-0008',
    'version': 1,
    'kind': 'Initial',
    'title': 'G+1 residence',
    'quotationDate': '2026-10-02',
    'status': 'Approved',
    'grandTotal': 656200.0,
    'approvedAtUtc': '2026-10-26T18:27:48.566892Z',
  },
];

Map<String, dynamic> previewJson() => {
  'id': null,
  'projectId': projectId,
  'projectName': 'Villa - Whitefield',
  'clientName': 'Mr. Rahul Sharma',
  'settlementNumber': null,
  'version': 1,
  'status': 'Draft',
  'settlementDate': '2026-10-26',
  'approvedQuotations': 656200.0,
  'approvedVariations': 50000.0,
  'contractValue': 706200.0,
  'clientAdvances': 200000.0,
  'materialCostNet': 30336.99,
  'laborAllocated': 2890.0,
  'siteExpenses': 1450.0,
  'vehicleCosts': 2600.0,
  'totalProjectCost': 37276.99,
  'priorSettlements': 0.0,
  'netAmount': 506200.0,
  'direction': 'Receivable',
  'projectMargin': 668923.01,
  'rule': rule,
  'quotations': quotationsJson(),
  'notes': null,
  'certificateAttachmentId': null,
  'certificateUrl': null,
  'finalizedByUserId': null,
  'finalizedAtUtc': null,
  'createdAtUtc': null,
};

Map<String, dynamic> draftJson() => {
  ...previewJson(),
  'id': settlementId,
  'settlementNumber': 'ST-2026-0004',
  'settlementDate': '2026-10-31',
  'notes': 'Postman run',
  'createdAtUtc': '2026-10-31T10:00:00Z',
};

Map<String, dynamic> finalizedJson() => {
  ...draftJson(),
  'status': 'Finalized',
  'certificateAttachmentId': 'att-1',
  'certificateUrl': 'https://files.example/cert.pdf',
  'finalizedByUserId': 'user-1',
  'finalizedAtUtc': '2026-10-31T12:00:00Z',
};

Settlement samplePreview() => Settlement(
  projectId: projectId,
  projectName: 'Villa - Whitefield',
  clientName: 'Mr. Rahul Sharma',
  version: 1,
  status: SettlementStatus.draft,
  settlementDate: DateTime.utc(2026, 10, 26),
  approvedQuotations: d('656200'),
  approvedVariations: d('50000'),
  contractValue: d('706200'),
  clientAdvances: d('200000'),
  materialCostNet: d('30336.99'),
  laborAllocated: d('2890'),
  siteExpenses: d('1450'),
  vehicleCosts: d('2600'),
  totalProjectCost: d('37276.99'),
  priorSettlements: d('0'),
  netAmount: d('506200'),
  direction: SettlementDirection.receivable,
  projectMargin: d('668923.01'),
  rule: rule,
  quotations: [
    SettlementQuotation(
      id: '8efe3def-f1eb-47cf-b784-ae8602329a3d',
      quotationNumber: 'QT-2026-0008',
      version: 1,
      kind: QuotationKind.initial,
      title: 'G+1 residence',
      quotationDate: DateTime.utc(2026, 10, 2),
      status: QuotationStatus.approved,
      grandTotal: d('656200'),
      approvedAtUtc: DateTime.utc(2026, 10, 26, 18, 27, 48, 566, 892),
    ),
  ],
);

Settlement sampleDraft() => samplePreview().copyWith(
  id: settlementId,
  settlementNumber: 'ST-2026-0004',
  settlementDate: DateTime.utc(2026, 10, 31),
  notes: 'Postman run',
  createdAtUtc: DateTime.utc(2026, 10, 31, 10),
);

Settlement sampleFinalized() => sampleDraft().copyWith(
  status: SettlementStatus.finalized,
  certificateAttachmentId: 'att-1',
  certificateUrl: 'https://files.example/cert.pdf',
  finalizedByUserId: 'user-1',
  finalizedAtUtc: DateTime.utc(2026, 10, 31, 12),
);

Project sampleProject({ProjectStatus status = ProjectStatus.active}) => Project(
  id: projectId,
  clientId: 'client-1',
  clientName: 'Mr. Rahul Sharma',
  name: 'Villa - Whitefield',
  category: ProjectCategory.newBuilding,
  groundFloorSqft: d('1200'),
  firstFloorSqft: d('1000'),
  totalSqft: d('2200'),
  totalSqftOverridden: false,
  status: status,
  isArchived: false,
  createdAtUtc: DateTime.utc(2026, 9),
  updatedAtUtc: DateTime.utc(2026, 10),
  place: 'Whitefield',
);

ProjectDetail sampleProjectDetail({
  ProjectStatus status = ProjectStatus.active,
}) => ProjectDetail(
  project: sampleProject(status: status),
  balance: ProjectBalance(
    credits: d('0'),
    debits: d('0'),
    balance: d('0'),
    approvedContractValue: d('0'),
    advancesReceived: d('0'),
  ),
  attachments: const [],
  assignedUserIds: const [],
);
