import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_change.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_employee_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_entry.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_project_option.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_record.dart';
import 'package:heavens_architecture/features/attendance/domain/entities/attendance_status.dart';

// Payloads copied from ../HeavenArchitecture/docs/api/api-examples.json
// (`GET /api/v1/attendance`, `POST /api/v1/attendance`).

const attendanceEmployeeId = 'ab913b79-4a03-46b4-adb9-29f54ca66588';
const attendanceProjectId = '70b27364-8028-4379-9020-30ca5a48c4ce';

Map<String, dynamic> attendanceJson({
  String id = '43651d92-489a-47e3-9e97-1943dd28e7b5',
  String status = 'HalfDay',
  Object units = 0.5,
  String? projectId = attendanceProjectId,
  String? projectName = 'Villa - Whitefield (Postman)',
  Object overtimeHours = 0.0,
  Object overtimeShifts = 0,
}) => {
  'id': id,
  'employeeId': attendanceEmployeeId,
  'employeeName': 'Imran Khan',
  'workDate': '2023-02-08',
  'status': status,
  'units': units,
  'projectId': projectId,
  'projectName': projectName,
  'overtimeHours': overtimeHours,
  'overtimeShifts': overtimeShifts,
  'note': null,
  'createdByUserId': '11111111-1111-4111-8111-111111111111',
  'createdAtUtc': '2026-10-26T18:27:55.46467Z',
  'updatedAtUtc': '2026-10-26T18:27:55.46467Z',
};

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(List<Object?> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': items.isEmpty ? 0 : 1,
  },
};

Paged<T> pageOf<T>(List<T> items, {int totalCount = -1}) => Paged<T>(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: totalCount < 0 ? items.length : totalCount,
  totalPages: items.isEmpty ? 0 : 1,
);

AttendanceRecord sampleRecord({
  String id = 'a1',
  String employeeId = 'e1',
  String employeeName = 'Ravi Kumar',
  AttendanceStatus status = AttendanceStatus.fullDay,
  String? projectId = 'p1',
  String? projectName = 'Greenfield Residence',
}) => AttendanceRecord(
  id: id,
  employeeId: employeeId,
  employeeName: employeeName,
  workDate: DateTime.utc(2026, 10, 29),
  status: status,
  units: Decimal.one,
  overtimeHours: Decimal.parse('1.5'),
  overtimeShifts: Decimal.zero,
  projectId: projectId,
  projectName: projectName,
  createdAtUtc: DateTime.utc(2026, 10, 29, 9),
  updatedAtUtc: DateTime.utc(2026, 10, 29, 9),
);

AttendanceEntry sampleEntry({
  String employeeId = 'e1',
  AttendanceStatus status = AttendanceStatus.fullDay,
  Decimal? overtimeHours,
  Decimal? overtimeShifts,
  String? projectId = 'p1',
  String? note,
}) => AttendanceEntry(
  employeeId: employeeId,
  workDate: DateTime.utc(2026, 10, 29),
  status: status,
  overtimeHours: overtimeHours ?? Decimal.zero,
  overtimeShifts: overtimeShifts ?? Decimal.zero,
  projectId: projectId,
  note: note,
);

AttendanceChange sampleChange({
  AttendanceStatus status = AttendanceStatus.halfDay,
  Decimal? overtimeHours,
}) => AttendanceChange(
  attendanceId: 'a1',
  status: status,
  overtimeHours: overtimeHours ?? Decimal.zero,
  overtimeShifts: Decimal.zero,
  projectId: 'p1',
);

const sampleEmployees = [
  AttendanceEmployeeOption(id: 'e1', fullName: 'Ravi Kumar', role: 'Mason'),
];

const sampleProjects = [
  AttendanceProjectOption(
    id: 'p1',
    name: 'Greenfield Residence',
    status: ProjectOptionStatus.active,
    clientName: 'Northstar Homes',
  ),
];
