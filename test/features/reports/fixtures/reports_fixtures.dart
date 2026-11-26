// Payloads from `HeavenArchitecture/docs/api/api-examples.json`, with the
// example file's "… n more" placeholders removed. Test-only data.
import 'package:heavens_architecture/features/reports/data/models/cashbook_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/dashboard_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/payroll_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/profit_loss_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/project_statement_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vehicle_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vendor_statement_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/entities/vendor_statement.dart';

const projectId = '70b27364-8028-4379-9020-30ca5a48c4ce';
const vendorId = '4f9f3f2c-7e96-43cc-87cb-76f264d2cabb';
const exportId = '26d393de-16c8-42ab-bb10-18f0ba5ba4a9';
const shareId = 'f12c6c94-456f-43fd-8cf9-904424c4cb00';

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(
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

Map<String, dynamic> metaJson({
  String from = '2026-10-01',
  String to = '2026-10-31',
  Map<String, String> filters = const {},
  List<String> includes = const ['posted/active records only'],
}) => {
  'from': from,
  'to': to,
  'timeZoneId': 'Asia/Kolkata',
  'currency': 'INR',
  'filters': filters,
  'includes': includes,
  'generatedAtUtc': '2026-10-26T18:27:58.6146182Z',
};

Map<String, dynamic> dashboardJson() => {
  'meta': metaJson(
    includes: [
      'posted/active records only',
      'drafts, voided and cancelled records excluded',
    ],
  ),
  'activeProjects': 4,
  'closedProjects': 1,
  'approvedQuotationValue': 2774800.0,
  'clientAdvancesReceived': 800000.0,
  'materialCostNet': 219152.96,
  'laborPaid': 14200.0,
  'siteExpenses': 8800.0,
  'overheadExpenses': 49500.0,
  'assetPurchases': 180000.0,
  'vehicleIncome': 66000.0,
  'vehicleExpenses': 14350.0,
  'cashInflows': 1011450.0,
  'cashOutflows': 541559.0,
  'cashClosingBalance': 568271.0,
  'vendorPayablesOutstanding': 109347.96,
  'payrollPending': 4500.0,
  'capturesAwaitingReview': 1,
  'billsAwaitingPosting': 1,
  'profitLoss': 2534797.04,
  'recentActivity': [
    {
      'atUtc': '2026-10-26T18:27:58.524116Z',
      'action': 'asset_expense.voided',
      'entityType': 'AssetOrExpense',
      'entityId': 'ea73a73c-049d-41de-a484-809c66a53349',
      'actorUserId': '11111111-1111-4111-8111-111111111111',
      'reason': 'Returned scaffolding',
    },
  ],
};

Map<String, dynamic> projectStatementJson() => {
  'meta': metaJson(
    to: '2026-12-31',
    filters: {'projectId': projectId},
    includes: ['all project ledger entries including reversals'],
  ),
  'project': {
    'id': projectId,
    'clientId': '0ce9ccac-ffbe-4184-867e-3062504162d9',
    'clientName': 'Mr. Rahul Sharma',
    'name': 'Villa - Whitefield (Postman)',
    'category': 'NewBuilding',
    'siteAddress': 'Plot 42, Palm Meadows',
    'place': 'Whitefield',
    'status': 'Active',
    'startDate': '2026-10-01',
    'endDate': null,
  },
  'ledger': {
    'projectId': projectId,
    'projectName': 'Villa - Whitefield (Postman)',
    'from': '2026-10-01',
    'to': '2026-12-31',
    'opening': -2890.0,
    'credits': 911799.7,
    'debits': 39986.69,
    'closing': 868923.01,
    'signConvention': 'Credit = approved quotations/variations.',
    'entries': [
      {
        'id': '6446d476-6a92-4d66-beb9-faec60c62a72',
        'entryDate': '2026-10-05',
        'direction': 'Credit',
        'kind': 'ClientAdvance',
        'amount': 200000.0,
        'description': 'Client advance (RTGS-1793039270)',
        'sourceType': 'ClientAdvance',
        'sourceId': '026a4aa5-349a-4c37-b69b-bbed0f5e5a61',
        'reversesEntryId': null,
        'isReversed': false,
        'runningBalance': 197110.0,
      },
      {
        'id': '207ccce4-80a5-40a1-adbe-538db041b7f2',
        'entryDate': '2026-10-07',
        'direction': 'Debit',
        'kind': 'SiteExpense',
        'amount': 3000.0,
        'description': 'SiteExpense Hire: Scaffolding hire',
        'sourceType': 'AssetOrExpense',
        'sourceId': 'ea73a73c-049d-41de-a484-809c66a53349',
        'reversesEntryId': null,
        'isReversed': true,
        'runningBalance': 194110.0,
      },
    ],
  },
  'byKind': [
    {'kind': 'ClientAdvance', 'credits': 200000.0, 'debits': 0, 'count': 1},
  ],
};

Map<String, dynamic> vendorStatementJson() => {
  'meta': metaJson(
    from: '2026-09-01',
    to: '2026-12-31',
    filters: {'vendorId': vendorId},
  ),
  'vendor': {
    'id': vendorId,
    'name': 'Bright Electricals 1793039272',
    'contactPerson': 'Anil Kumar',
    'phone': '9886012345',
    'category': 'Electrical',
    'gstin': null,
    'remainingPayable': 31336.99,
  },
  'ledger': {
    'vendorId': vendorId,
    'vendorName': 'Bright Electricals 1793039272',
    'from': '2026-09-01',
    'to': '2026-12-31',
    'openingPayable': 0,
    'credits': 38436.69,
    'debits': 7099.7,
    'closingPayable': 31336.99,
    'signConvention': 'Payable convention.',
    'entries': [
      {
        'id': '16699ca3-4290-48c4-bc03-f3dd1f1cda62',
        'entryDate': '2026-09-30',
        'direction': 'Credit',
        'kind': 'OpeningBalance',
        'amount': 5000.0,
        'description': 'Opening balance',
        'sourceType': 'VendorOpeningBalance',
        'sourceId': vendorId,
        'projectId': null,
        'reversesEntryId': null,
        'isReversed': false,
        'runningPayable': 5000.0,
      },
      {
        'id': 'r1',
        'entryDate': '2026-10-15',
        'direction': 'Debit',
        'kind': 'Return',
        'amount': 99.7,
        'description': 'Return',
        'sourceType': 'MaterialReturn',
        'sourceId': 's1',
        'projectId': projectId,
        'reversesEntryId': null,
        'isReversed': false,
        'runningPayable': 4900.3,
      },
    ],
  },
  'bills': [
    {
      'billId': 'feb5fff9-289d-443a-b2f0-7a0a14a0dddd',
      'billNumber': 'W-1793039272',
      'billDate': '2026-10-12',
      'projectName': 'Villa - Whitefield (Postman)',
      'status': 'Posted',
      'netAmount': 5398.0,
      'returns': 99.7,
    },
  ],
};

Map<String, dynamic> payrollJson() => {
  'meta': metaJson(from: '2023-02-06', to: '2023-02-12'),
  'rows': [
    {
      'employeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
      'employeeName': 'Imran Khan',
      'weeks': 1,
      'units': 2.5,
      'regularPay': 2250.0,
      'overtimeHours': 2.0,
      'overtimeShifts': 1.0,
      'otPay': 640.0,
      'advances': 1000.0,
      'deductions': 150.0,
      'netPay': 1740.0,
      'paid': 1740.0,
      'pending': 0,
    },
  ],
  'totalRegular': 2250.0,
  'totalOt': 640.0,
  'totalAdvances': 1000.0,
  'totalDeductions': 150.0,
  'totalNet': 1740.0,
  'totalPaid': 1740.0,
  'totalPending': 0,
};

Map<String, dynamic> vehiclesJson() => {
  'meta': metaJson(),
  'rows': [
    {
      'vehicleId': 'a2000000-0000-4000-8000-000000000002',
      'vehicleName': 'JCB 3DX',
      'registrationNumber': 'KA05MN7788',
      'income': 18000.0,
      'expenses': {'DriverBata': 1500.0, 'Maintenance': 2200.0},
      'totalExpenses': 3700.0,
      'margin': 14300.0,
    },
  ],
  'totalIncome': 66000.0,
  'totalExpenses': 14350.0,
  'totalMargin': 51650.0,
};

Map<String, dynamic> cashbookJson() => {
  'meta': metaJson(),
  'cashbook': {
    'from': '2026-10-01',
    'to': '2026-10-31',
    'accountId': null,
    'opening': 98380.0,
    'inflows': 1011450.0,
    'outflows': 541559.0,
    'closing': 568271.0,
    'rule': 'Closing = opening + inflows − outflows.',
    'accounts': [
      {
        'accountId': '44444444-4444-4444-8444-444444444442',
        'name': 'Bank',
        'type': 'Bank',
        'opening': 100000.0,
        'inflows': 302000.0,
        'outflows': 505049.0,
        'closing': -103049.0,
      },
    ],
    'entries': [
      {
        'id': 'b6000000-0000-4000-8000-000000000003',
        'entryDate': '2026-10-01',
        'accountId': '44444444-4444-4444-8444-444444444441',
        'accountName': 'Cash in hand',
        'direction': 'Inflow',
        'amount': 25000.0,
        'description': 'Transfer Bank → Cash in hand',
        'sourceType': 'CashTransfer',
        'sourceId': 'ad000000-0000-4000-8000-000000000001',
        'projectId': null,
        'reconciliationState': 'Unreconciled',
        'reversesEntryId': null,
        'isReversed': false,
      },
    ],
  },
};

Map<String, dynamic> profitLossJson() => {
  'meta': metaJson(),
  'basis': 'Revenue: approved quotations/variations plus vehicle hire income.',
  'revenue': [
    {'label': 'Approved quotations and variations', 'amount': 2774800.0},
    {'label': 'Vehicle hire income', 'amount': 66000.0},
  ],
  'expenses': [
    {'label': 'Materials (net of returns)', 'amount': 219152.96},
    {'label': 'Wages paid (gross)', 'amount': 14200.0},
  ],
  'totalRevenue': 2840800.0,
  'totalExpenses': 306002.96,
  'profitLoss': 2534797.04,
  'excludedFromProfitLoss': [
    {'label': 'Asset purchases (capital)', 'amount': 180000.0},
    {'label': 'Client advances received', 'amount': 800000.0},
  ],
};

Map<String, dynamic> exportJobJson({
  String status = 'Completed',
  String? error,
  String? downloadUrl = '/api/v1/files/6302518b?token=abc',
}) => {
  'id': exportId,
  'reportType': 'ProjectStatement',
  'format': 'Xlsx',
  'status': status,
  'fileName': 'projectstatement_202610261827.xlsx',
  'sizeBytes': 10699,
  'downloadUrl': downloadUrl,
  'expiresAtUtc': '2026-10-27T18:27:59.6595035Z',
  'error': error,
  'createdAtUtc': '2026-10-26T18:27:59.7875098Z',
  'completedAtUtc': '2026-10-26T18:27:59.7872831Z',
};

Map<String, dynamic> exportRequestJson() => {
  'reportType': 'ProjectStatement',
  'format': 'Xlsx',
  'from': '2026-10-01',
  'to': '2026-12-31',
  'projectId': projectId,
  'vendorId': null,
  'employeeId': null,
  'vehicleId': null,
  'accountId': null,
  'quotationId': null,
  'settlementId': null,
  'payrollRunId': null,
  'includeAttachments': true,
};

Map<String, dynamic> shareJson({String? revokedAtUtc}) => {
  'id': shareId,
  'url': '/api/v1/shared/token.4J6HvKcGFgdy1JfhYCR9G3UixuMfWsjJTQgSFdyVaA8',
  'expiresAtUtc': '2026-10-27T18:28:01.1578522Z',
  'label': 'Quotation for client',
  'exportId': 'd70b0e4d-f356-4ff4-857b-b5161cf4ef3d',
  'attachmentId': null,
  'revokedAtUtc': revokedAtUtc,
  'downloadCount': 0,
};

// Entities, built through the models so they match real payloads.

DashboardReport dashboardReport() =>
    DashboardReportModel.fromJson(dashboardJson()).toEntity();

ProjectStatement projectStatement() =>
    ProjectStatementModel.fromJson(projectStatementJson()).toEntity();

VendorStatement vendorStatement() =>
    VendorStatementModel.fromJson(vendorStatementJson()).toEntity();

PayrollReport payrollReport() =>
    PayrollReportModel.fromJson(payrollJson()).toEntity();

VehicleReport vehicleReport() =>
    VehicleReportModel.fromJson(vehiclesJson()).toEntity();

CashbookReport cashbookReport() =>
    CashbookReportModel.fromJson(cashbookJson()).toEntity();

ProfitLossReport profitLossReport() =>
    ProfitLossReportModel.fromJson(profitLossJson()).toEntity();

ExportJob exportJob({
  ExportStatus status = ExportStatus.completed,
  String? downloadUrl = '/api/v1/files/6302518b?token=abc',
  String? error,
  DateTime? expiresAtUtc,
}) => ExportJob(
  id: exportId,
  reportType: ExportReportType.projectStatement,
  format: ExportFormat.xlsx,
  status: status,
  fileName: 'projectstatement_202610261827.xlsx',
  sizeBytes: 10699,
  downloadUrl: downloadUrl,
  error: error,
  expiresAtUtc: expiresAtUtc ?? DateTime.utc(2100),
  createdAtUtc: DateTime.utc(2026, 10, 26, 18, 27),
  completedAtUtc: DateTime.utc(2026, 10, 26, 18, 27),
);

ShareLink shareLink({
  DateTime? expiresAtUtc,
  DateTime? revokedAtUtc,
  String? label = 'Quotation for client',
}) => ShareLink(
  id: shareId,
  url: '/api/v1/shared/token.abc',
  expiresAtUtc: expiresAtUtc ?? DateTime.utc(2100),
  downloadCount: 2,
  label: label,
  exportId: exportId,
  revokedAtUtc: revokedAtUtc,
);

const projectOptions = [
  ReportLookupOption(
    id: projectId,
    label: 'Villa - Whitefield',
    detail: 'Mr. Rahul Sharma',
  ),
];

const clientOptions = [
  ReportLookupOption(
    id: '0ce9ccac-ffbe-4184-867e-3062504162d9',
    label: 'Mr. Rahul Sharma',
    detail: 'Whitefield',
  ),
];

const projectLookup = ReportLookupResult(
  options: projectOptions,
  totalCount: 1,
);

const clientLookup = ReportLookupResult(options: clientOptions, totalCount: 1);
