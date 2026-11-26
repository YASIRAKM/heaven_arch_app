import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_status.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';

/// Test data from `../HeavenArchitecture/docs/api/api-examples.json` and the
/// C# sample template. Test-only.

Decimal d(String value) => Decimal.parse(value);

const projectId = '70b27364-8028-4379-9020-30ca5a48c4ce';
const quotationId = '8efe3def-f1eb-47cf-b784-ae8602329a3d';
const revisionId = '6f66486a-978b-4c36-b4fb-08d6bdab18fc';

/// `GET /quotations/{id}` as the API sends it (approve response shape),
/// trimmed to two phases.
Map<String, dynamic> quotationJson({
  String id = quotationId,
  String status = 'Approved',
  int version = 1,
  Object grandTotal = 656200.0,
}) => {
  'id': id,
  'projectId': projectId,
  'projectName': 'Villa - Whitefield (Postman)',
  'quotationNumber': 'QT-2026-0008',
  'version': version,
  'rootQuotationId': quotationId,
  'previousVersionId': null,
  'kind': 'Initial',
  'title': 'G+1 residence — construction and design',
  'quotationDate': '2026-10-02',
  'validUntil': '2026-11-15',
  'status': status,
  'constructionLaborSubtotal': 212700.0,
  'constructionMaterialSubtotal': 415000,
  'designFees': 28500.0,
  'totalLabor': 212700,
  'totalMaterialsAndDesign': 443500.0,
  'grandTotal': grandTotal,
  'notes': 'Approved by client on call',
  'submittedAtUtc': '2026-10-26T18:27:48.4Z',
  'approvedByUserId': '11111111-2222-3333-4444-555555555555',
  'approvedAtUtc': '2026-10-26T18:27:48.566892Z',
  'rejectedAtUtc': null,
  'rejectReason': null,
  'phases': [
    {
      'id': 'c5c1529b-06d1-4fda-9a7d-eeafb3405656',
      'name': 'RCC Belt',
      'kind': 'Construction',
      'sortOrder': 1,
      'laborSubtotal': 24000,
      'materialSubtotal': 42000.0,
      'subtotal': 66000,
      'lines': [
        {
          'id': '556f6790-069e-419d-91dc-e8c54c760c41',
          'itemNo': '1.1',
          'description': 'Belt concrete',
          'laborAmount': 20000,
          'materialAmount': 40000.0,
          'lineTotal': 60000,
          'sortOrder': 1,
        },
        {
          'id': '58a41433-0ffa-4705-a7db-fd2df5593b4f',
          'itemNo': '1.2',
          'description': 'Plinth waterproofing / DPC',
          'laborAmount': 4000,
          'materialAmount': 2000,
          'lineTotal': 6000,
          'sortOrder': 2,
        },
      ],
    },
    {
      'id': 'd1',
      'name': 'Design / Permissions',
      'kind': 'DesignPermission',
      'sortOrder': 7,
      'laborSubtotal': 0,
      'materialSubtotal': 28500,
      'subtotal': 28500,
      'lines': [
        {
          'id': 'd1-1',
          'itemNo': '7.1',
          'description': '2D Plan',
          'laborAmount': 0,
          'materialAmount': 3000,
          'lineTotal': 3000,
          'sortOrder': 1,
        },
      ],
    },
  ],
  'createdAtUtc': '2026-10-26T18:27:48.080981Z',
  'updatedAtUtc': '2026-10-26T18:27:48.5689702Z',
};

/// `GET /projects/{projectId}/quotations` row.
Map<String, dynamic> summaryJson({
  String id = quotationId,
  String status = 'Approved',
  int version = 1,
  Object grandTotal = 656200.0,
}) => {
  'id': id,
  'quotationNumber': 'QT-2026-0008',
  'version': version,
  'kind': 'Initial',
  'title': 'G+1 residence — construction and design',
  'quotationDate': '2026-10-02',
  'status': status,
  'grandTotal': grandTotal,
  'approvedAtUtc': status == 'Approved' ? '2026-10-26T18:27:48.566892Z' : null,
};

Map<String, dynamic> templateJson() => {
  'id': 'default-residential',
  'name': 'Residential construction (sample)',
  'totalLabor': 212700,
  'totalMaterialsAndDesign': 443500,
  'designFees': 28500,
  'grandTotal': 656200,
  'phases': [
    {
      'name': 'RCC Belt',
      'kind': 'Construction',
      'sortOrder': 1,
      'lines': [
        {
          'itemNo': '1.1',
          'description': 'Belt concrete',
          'laborAmount': 20000,
          'materialAmount': 40000,
          'sortOrder': 1,
        },
      ],
    },
  ],
};

Map<String, dynamic> projectJson() => {
  'id': projectId,
  'clientId': '0ce9ccac-ffbe-4184-867e-3062504162d9',
  'clientName': 'Mr. Rahul Sharma',
  'name': 'Villa - Whitefield (Postman)',
  'category': 'NewBuilding',
  'status': 'Active',
  'isArchived': false,
};

QuotationLine line({String id = 'l1', String labor = '20000'}) => QuotationLine(
  id: id,
  itemNo: '1.1',
  description: 'Belt concrete',
  laborAmount: d(labor),
  materialAmount: d('40000'),
  lineTotal: d(labor) + d('40000'),
  sortOrder: 1,
);

Quotation quotation({
  String id = quotationId,
  QuotationStatus status = QuotationStatus.draft,
  int version = 1,
  String? rejectReason,
}) => Quotation(
  id: id,
  projectId: projectId,
  projectName: 'Greenfield Residence',
  quotationNumber: 'QT-2043',
  version: version,
  rootQuotationId: quotationId,
  previousVersionId: null,
  kind: QuotationKind.initial,
  title: 'Initial',
  quotationDate: DateTime.utc(2026, 10, 28),
  validUntil: null,
  status: status,
  constructionLaborSubtotal: d('1460000'),
  constructionMaterialSubtotal: d('3120000'),
  designFees: d('220000'),
  totalLabor: d('1460000'),
  totalMaterialsAndDesign: d('3340000'),
  grandTotal: d('4800000'),
  notes: null,
  submittedAtUtc: null,
  approvedByUserId: null,
  approvedAtUtc: null,
  rejectedAtUtc: null,
  rejectReason: rejectReason,
  phases: [
    QuotationPhase(
      id: 'p1',
      name: 'Site & foundation',
      kind: QuotationPhaseKind.construction,
      sortOrder: 1,
      laborSubtotal: d('20000'),
      materialSubtotal: d('40000'),
      subtotal: d('60000'),
      lines: [line()],
    ),
  ],
  createdAtUtc: DateTime.utc(2026, 10, 28, 9),
  updatedAtUtc: DateTime.utc(2026, 10, 28, 9),
);

QuotationSummary summary({
  String id = quotationId,
  QuotationStatus status = QuotationStatus.draft,
  int version = 1,
  String number = 'QT-2043',
  String title = 'Initial',
  String total = '4800000',
}) => QuotationSummary(
  id: id,
  quotationNumber: number,
  version: version,
  kind: QuotationKind.initial,
  title: title,
  quotationDate: DateTime.utc(2026, 10, 28),
  status: status,
  grandTotal: d(total),
  approvedAtUtc: null,
);

const project = QuotationProject(
  id: projectId,
  name: 'Greenfield Residence',
  clientName: 'Northstar Homes',
);

QuotationDraft draft() => QuotationDraft(
  kind: QuotationKind.initial,
  title: 'G+1 residence',
  quotationDate: DateTime.utc(2026, 10, 2),
  validUntil: DateTime.utc(2026, 11),
  phases: [
    QuotationPhaseDraft(
      name: 'RCC Belt',
      kind: QuotationPhaseKind.construction,
      sortOrder: 1,
      lines: [
        QuotationLineDraft(
          itemNo: '1.1',
          description: 'Belt concrete',
          laborAmount: d('20000'),
          materialAmount: d('40000'),
          sortOrder: 1,
        ),
      ],
    ),
  ],
);

QuotationTemplate template() => QuotationTemplate(
  id: 'default-residential',
  name: 'Residential construction (sample)',
  totalLabor: d('212700'),
  totalMaterialsAndDesign: d('443500'),
  designFees: d('28500'),
  grandTotal: d('656200'),
  phases: draft().phases,
);
