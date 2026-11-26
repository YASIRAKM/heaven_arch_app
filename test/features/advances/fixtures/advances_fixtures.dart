import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';

// Payloads shaped like the C# DTOs (`ClientAdvanceDto`, `EmployeeAdvanceDto`,
// `EmployeeDto`, `CashAccountDto`, `ProjectDetailDto`). Names come from the
// prototype's sample rows, which are allowed in test/ only.

const projectId = '7a000000-0000-4000-8000-000000000001';
const employeeId = '7a000000-0000-4000-8000-0000000000e1';
const accountId = '7a000000-0000-4000-8000-0000000000a1';

Decimal d(String value) => Decimal.parse(value);

Json clientAdvanceJson({
  String id = 'adv-1',
  String status = 'Active',
  String mode = 'Bank',
  Object amount = 800000,
}) => {
  'id': id,
  'projectId': projectId,
  'receivedDate': '2026-10-26',
  'amount': amount,
  'mode': mode,
  'cashAccountId': accountId,
  'reference': 'RC-105',
  'notes': null,
  'status': status,
  'createdAtUtc': '2026-10-26T06:00:00Z',
};

Json employeeAdvanceJson({
  String id = 'ea-1',
  String status = 'Open',
  String? recoveredInPaymentId,
  Object amount = 8000.0,
}) => {
  'id': id,
  'employeeId': employeeId,
  'advanceDate': '2026-10-21',
  'amount': amount,
  'reason': 'Family function',
  'status': status,
  'cashAccountId': accountId,
  'recoveredInPaymentId': recoveredInPaymentId,
  'createdAtUtc': '2026-10-21T04:30:00Z',
};

Json advanceProjectJson({String status = 'Active'}) => {
  'id': projectId,
  'clientId': 'client-1',
  'clientName': 'Northstar Homes',
  'name': 'Greenfield Residence',
  'category': 'NewBuilding',
  'siteAddress': null,
  'place': 'Bengaluru',
  'groundFloorSqft': 1620,
  'firstFloorSqft': 1620,
  'totalSqft': 3240,
  'totalSqftOverridden': false,
  'designerName': null,
  'contractorName': null,
  'status': status,
  'startDate': null,
  'endDate': null,
  'notes': null,
  'closedAtUtc': null,
  'isArchived': false,
  'createdAtUtc': '2026-04-01T05:30:00Z',
  'updatedAtUtc': '2026-10-26T09:00:00Z',
};

Json projectDetailJson({String status = 'Active'}) => {
  'project': advanceProjectJson(status: status),
  'balance': {
    'credits': 3300000,
    'debits': 760000,
    'balance': 2540000.0,
    'approvedContractValue': 2500000,
    'advancesReceived': 800000,
  },
  'attachments': <Object?>[],
  'assignedUserIds': <Object?>[],
};

Json employeeJson({bool isActive = true}) => {
  'id': employeeId,
  'fullName': 'Ravi Kumar',
  'role': 'Mason',
  'phone': null,
  'email': null,
  'joiningDate': '2025-01-06',
  'wageType': 'Daily',
  'dailyRate': 950,
  'monthlySalary': 0,
  'effectiveDailyRate': 950,
  'hourlyOtRate': 120,
  'shiftOtRate': 0,
  'payeeDetails': null,
  'isActive': isActive,
  'notes': null,
  'openAdvances': 8000,
  'createdAtUtc': '2025-01-06T04:30:00Z',
  'updatedAtUtc': '2026-10-21T04:30:00Z',
};

Json cashAccountJson({bool isActive = true, bool isDefault = true}) => {
  'id': accountId,
  'name': 'HDFC Current',
  'type': 'Bank',
  'openingBalance': 0,
  'openingDate': '2026-04-01',
  'isDefault': isDefault,
  'isActive': isActive,
  'currentBalance': 1250000.5,
};

Map<String, Object?> envelope(Object? data) => {'data': data, 'meta': {}};

Map<String, Object?> pagedEnvelope(List<Object?> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': 1,
  },
};

ClientAdvance sampleReceipt({
  String id = 'adv-1',
  RecordStatus status = RecordStatus.active,
}) => ClientAdvance(
  id: id,
  projectId: projectId,
  receivedDate: DateTime.utc(2026, 10, 26),
  amount: d('800000'),
  mode: PaymentMode.bank,
  cashAccountId: accountId,
  status: status,
  createdAtUtc: DateTime.utc(2026, 10, 26, 6),
  reference: 'RC-105',
);

EmployeeAdvance sampleAdvance({
  String id = 'ea-1',
  AdvanceStatus status = AdvanceStatus.open,
  String? recoveredInPaymentId,
}) => EmployeeAdvance(
  id: id,
  employeeId: employeeId,
  advanceDate: DateTime.utc(2026, 10, 21),
  amount: d('8000'),
  status: status,
  cashAccountId: accountId,
  createdAtUtc: DateTime.utc(2026, 10, 21, 4, 30),
  reason: 'Family function',
  recoveredInPaymentId: recoveredInPaymentId,
);

const sampleAdvanceProject = AdvanceProject(
  id: projectId,
  name: 'Greenfield Residence',
  clientId: 'client-1',
  clientName: 'Northstar Homes',
  status: AdvanceProjectStatus.active,
);

AdvanceProjectSummary sampleSummary({
  AdvanceProjectStatus status = AdvanceProjectStatus.active,
}) => AdvanceProjectSummary(
  project: sampleAdvanceProject.copyWith(status: status),
  advancesReceived: d('800000'),
  balance: d('2540000'),
);

AdvanceEmployee sampleEmployee({bool isActive = true}) => AdvanceEmployee(
  id: employeeId,
  fullName: 'Ravi Kumar',
  isActive: isActive,
  openAdvances: d('8000'),
  role: 'Mason',
);

const sampleAccount = CashAccountOption(
  id: accountId,
  name: 'HDFC Current',
  type: CashAccountType.bank,
  isDefault: true,
  isActive: true,
);

ClientAdvanceDraft sampleReceiptDraft() => ClientAdvanceDraft(
  receivedDate: DateTime.utc(2026, 10, 26),
  amount: d('800000.5'),
  mode: PaymentMode.upi,
  reference: '  RC-105 ',
  notes: '   ',
);

EmployeeAdvanceDraft sampleAdvanceDraft() => EmployeeAdvanceDraft(
  advanceDate: DateTime.utc(2026, 10, 21),
  amount: d('8000'),
  reason: 'Family function',
  cashAccountId: accountId,
);

Paged<T> onePage<T>(List<T> items) => Paged<T>(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: items.isEmpty ? 0 : 1,
);
