import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_access.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_ledger.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_queries.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_records.dart';

// Payloads shaped like `api-examples.json` and the C# DTOs. Names come from
// the prototype's sample rows (allowed in test/ only). Numbers use both the
// `118` and `200000.0` forms the API sends.

const projectId = '3f1c2b7a-0000-4000-8000-000000000001';
const clientId = '3f1c2b7a-0000-4000-8000-0000000000c1';

Json projectJson({
  String id = projectId,
  String status = 'Active',
  String category = 'NewBuilding',
  Object groundFloorSqft = 1620,
  Object firstFloorSqft = 1620.0,
  Object totalSqft = 3240,
  bool totalSqftOverridden = false,
}) => {
  'id': id,
  'clientId': clientId,
  'clientName': 'Northstar Homes',
  'name': 'Greenfield Residence',
  'category': category,
  'siteAddress': 'Plot 12, Whitefield',
  'place': 'Bengaluru',
  'groundFloorSqft': groundFloorSqft,
  'firstFloorSqft': firstFloorSqft,
  'totalSqft': totalSqft,
  'totalSqftOverridden': totalSqftOverridden,
  'designerName': 'A. Rao',
  'contractorName': null,
  'status': status,
  'startDate': '2026-04-01',
  'endDate': null,
  'notes': null,
  'closedAtUtc': null,
  'isArchived': false,
  'createdAtUtc': '2026-04-01T05:30:00Z',
  'updatedAtUtc': '2026-10-26T09:00:00Z',
};

Json balanceJson() => {
  'credits': 3300000.0,
  'debits': 760000,
  'balance': 2540000,
  'approvedContractValue': 2500000,
  'advancesReceived': 800000.0,
};

Json attachmentJson() => {
  'id': 'att-1',
  'type': 'GroundFloor',
  'title': 'Ground floor plan v2',
  'file': {
    'id': 'file-1',
    'originalFileName': 'ground-floor.pdf',
    'contentType': 'application/pdf',
    'sizeBytes': 245760,
    'pageCount': 2,
    'url': 'https://files.example/signed/file-1',
    'createdAtUtc': '2026-04-02T10:00:00Z',
  },
};

Json projectDetailJson({String status = 'Active'}) => {
  'project': projectJson(status: status),
  'balance': balanceJson(),
  'attachments': [attachmentJson()],
  'assignedUserIds': ['user-sup'],
};

Json ledgerEntryJson({
  String id = 'le-1',
  String direction = 'Credit',
  String kind = 'ClientAdvance',
  Object amount = 800000,
  Object runningBalance = 800000.0,
}) => {
  'id': id,
  'entryDate': '2026-10-26',
  'direction': direction,
  'kind': kind,
  'amount': amount,
  'description': 'Client advance received',
  'sourceType': 'ClientAdvance',
  'sourceId': 'adv-1',
  'reversesEntryId': null,
  'isReversed': false,
  'runningBalance': runningBalance,
};

Json ledgerJson() => {
  'projectId': projectId,
  'projectName': 'Greenfield Residence',
  'from': null,
  'to': null,
  'opening': 0,
  'credits': 800000,
  'debits': 0,
  'closing': 800000.0,
  'signConvention': 'Credits increase the balance; debits reduce it.',
  'entries': [ledgerEntryJson()],
};

Json quotationJson() => {
  'id': 'q-1',
  'quotationNumber': 'QT-0012',
  'version': 1,
  'kind': 'Initial',
  'title': 'Main construction',
  'quotationDate': '2026-04-05',
  'status': 'Approved',
  'grandTotal': 656200,
  'approvedAtUtc': '2026-04-10T08:00:00Z',
};

Json billJson() => {
  'id': 'b-1',
  'vendorName': 'Kaveri Cement & Steel',
  'billNumber': 'MB-018',
  'billDate': '2026-10-27',
  'category': 'Cement',
  'status': 'Posted',
  'netAmount': 640000,
  'netAfterReturns': 640000.0,
};

Json settlementJson({String? id = 'st-1'}) => {
  'id': id,
  'projectId': projectId,
  'settlementNumber': id == null ? null : 'ST-0003',
  'version': 1,
  'status': id == null ? 'Draft' : 'Finalized',
  'settlementDate': '2026-11-01',
  'contractValue': 2500000,
  'clientAdvances': 800000,
  'totalProjectCost': 760000,
  'priorSettlements': 0,
  'netAmount': 940000,
  'direction': 'Receivable',
  'rule': 'Contract value − client advances − prior settlements',
  'finalizedAtUtc': id == null ? null : '2026-11-02T08:00:00Z',
};

Json assignmentJson() => {
  'userId': 'user-sup',
  'fullName': 'Suresh Supervisor',
  'email': 'supervisor@heavenarchitecture.local',
  'role': 'SiteSupervisor',
  'assignedAtUtc': '2026-04-03T08:00:00Z',
};

Json memberJson({
  String userId = 'user-view',
  String role = 'Viewer',
  bool isActive = true,
}) => {
  'userId': userId,
  'fullName': 'Vani Viewer',
  'email': 'viewer@example.com',
  'phone': null,
  'role': role,
  'isActive': isActive,
  'lastLoginAtUtc': null,
};

Json clientOptionJson({String id = clientId, bool isArchived = false}) => {
  'id': id,
  'name': 'Northstar Homes',
  'place': 'Bengaluru',
  'isArchived': isArchived,
};

Map<String, Object?> envelope(Object? data) => {'data': data, 'meta': {}};

Map<String, Object?> pagedEnvelope(
  List<Object?> items, {
  int page = 1,
  int totalPages = 1,
}) => {
  'data': items,
  'meta': {
    'page': page,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': totalPages,
  },
};

Decimal d(String value) => Decimal.parse(value);

Project sampleProject({
  ProjectStatus status = ProjectStatus.active,
  String id = projectId,
}) => Project(
  id: id,
  clientId: clientId,
  clientName: 'Northstar Homes',
  name: 'Greenfield Residence',
  category: ProjectCategory.newBuilding,
  groundFloorSqft: d('1620'),
  firstFloorSqft: d('1620'),
  totalSqft: d('3240'),
  totalSqftOverridden: false,
  status: status,
  isArchived: false,
  createdAtUtc: DateTime.utc(2026, 4, 1, 5, 30),
  updatedAtUtc: DateTime.utc(2026, 10, 26, 9),
  siteAddress: 'Plot 12, Whitefield',
  place: 'Bengaluru',
  designerName: 'A. Rao',
  startDate: DateTime.utc(2026, 4),
);

ProjectDetail sampleDetail({ProjectStatus status = ProjectStatus.active}) =>
    ProjectDetail(
      project: sampleProject(status: status),
      balance: ProjectBalance(
        credits: d('3300000'),
        debits: d('760000'),
        balance: d('2540000'),
        approvedContractValue: d('2500000'),
        advancesReceived: d('800000'),
      ),
      attachments: [
        ProjectAttachment(
          id: 'att-1',
          type: ProjectAttachmentType.groundFloor,
          title: 'Ground floor plan v2',
          file: ProjectFile(
            id: 'file-1',
            originalFileName: 'ground-floor.pdf',
            contentType: 'application/pdf',
            sizeBytes: 245760,
            pageCount: 2,
            url: 'https://files.example/signed/file-1',
            createdAtUtc: DateTime.utc(2026, 4, 2, 10),
          ),
        ),
      ],
      assignedUserIds: const ['user-sup'],
    );

ProjectLedger sampleLedger() => ProjectLedger(
  projectId: projectId,
  projectName: 'Greenfield Residence',
  opening: Decimal.zero,
  credits: d('800000'),
  debits: Decimal.zero,
  closing: d('800000'),
  signConvention: 'Credits increase the balance; debits reduce it.',
  entries: [
    ProjectLedgerEntry(
      id: 'le-1',
      entryDate: DateTime.utc(2026, 10, 26),
      direction: LedgerDirection.credit,
      kind: ProjectLedgerKind.clientAdvance,
      amount: d('800000'),
      description: 'Client advance received',
      sourceType: 'ClientAdvance',
      sourceId: 'adv-1',
      isReversed: false,
      runningBalance: d('800000'),
    ),
  ],
);

ProjectAssignment sampleAssignment() => ProjectAssignment(
  userId: 'user-sup',
  fullName: 'Suresh Supervisor',
  email: 'supervisor@heavenarchitecture.local',
  role: MemberRole.siteSupervisor,
  assignedAtUtc: DateTime.utc(2026, 4, 3, 8),
);

const sampleMember = BusinessMember(
  userId: 'user-view',
  fullName: 'Vani Viewer',
  email: 'viewer@example.com',
  role: MemberRole.viewer,
  isActive: true,
);

const sampleClientOption = ClientOption(
  id: clientId,
  name: 'Northstar Homes',
  isArchived: false,
  place: 'Bengaluru',
);

ProjectDraft sampleDraft() => ProjectDraft(
  name: '  Greenfield Residence ',
  category: ProjectCategory.newBuilding,
  status: ProjectStatus.active,
  groundFloorSqft: d('1620'),
  firstFloorSqft: d('1620.5'),
  siteAddress: '   ',
  place: 'Bengaluru',
  startDate: DateTime.utc(2026, 4),
  endDate: DateTime.utc(2027, 3, 31),
);

ProjectQuotation sampleQuotation() => ProjectQuotation(
  id: 'q-1',
  quotationNumber: 'QT-0012',
  version: 1,
  kind: QuotationKind.initial,
  title: 'Main construction',
  quotationDate: DateTime.utc(2026, 4, 5),
  status: QuotationStatus.approved,
  grandTotal: d('656200'),
);

ProjectBill sampleBill() => ProjectBill(
  id: 'b-1',
  vendorName: 'Kaveri Cement & Steel',
  billNumber: 'MB-018',
  billDate: DateTime.utc(2026, 10, 27),
  status: MaterialBillStatus.posted,
  netAmount: d('640000'),
  netAfterReturns: d('640000'),
);

ProjectSettlement sampleSettlement({String? id = 'st-1'}) => ProjectSettlement(
  id: id,
  projectId: projectId,
  version: 1,
  status: id == null ? SettlementStatus.draft : SettlementStatus.finalized,
  settlementDate: DateTime.utc(2026, 11),
  contractValue: d('2500000'),
  clientAdvances: d('800000'),
  totalProjectCost: d('760000'),
  priorSettlements: Decimal.zero,
  netAmount: d('940000'),
  direction: SettlementDirection.receivable,
  rule: 'Contract value − client advances − prior settlements',
  settlementNumber: id == null ? null : 'ST-0003',
);

Paged<T> onePage<T>(List<T> items, {int totalPages = 1}) => Paged<T>(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: totalPages,
);
