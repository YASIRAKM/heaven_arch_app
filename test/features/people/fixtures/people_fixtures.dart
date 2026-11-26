import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_draft.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

// Payloads copied from ../HeavenArchitecture/docs/api/api-examples.json
// (`GET /api/v1/employees/{employeeId}`), with numbers in both `900.0` and
// `900` forms as the API sends them.

const employeeId = 'ab913b79-4a03-46b4-adb9-29f54ca66588';

Map<String, dynamic> employeeJson({
  String id = employeeId,
  String fullName = 'Imran Khan',
  String wageType = 'Daily',
  Object dailyRate = 900.0,
  Object monthlySalary = 0.0,
  Object effectiveDailyRate = 900.0,
  bool isActive = true,
}) => {
  'id': id,
  'fullName': fullName,
  'role': 'Mason',
  'phone': '9845000003',
  'email': null,
  'joiningDate': '2018-01-01',
  'wageType': wageType,
  'dailyRate': dailyRate,
  'monthlySalary': monthlySalary,
  'effectiveDailyRate': effectiveDailyRate,
  'hourlyOtRate': 120,
  'shiftOtRate': 400.0,
  'payeeDetails': 'UPI imran@upi',
  'isActive': isActive,
  'notes': null,
  'openAdvances': 0.0,
  'createdAtUtc': '2026-10-26T18:27:54.309529Z',
  'updatedAtUtc': '2026-10-26T18:27:54.309529Z',
};

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

Map<String, dynamic> pagedEnvelope(
  List<Object?> items, {
  int page = 1,
  int totalCount = -1,
}) => {
  'data': items,
  'meta': {
    'page': page,
    'pageSize': 25,
    'totalCount': totalCount < 0 ? items.length : totalCount,
    'totalPages': items.isEmpty ? 0 : 1,
  },
};

Paged<T> pageOf<T>(List<T> items, {int totalCount = -1, int totalPages = 1}) =>
    Paged<T>(
      items: items,
      page: 1,
      pageSize: 25,
      totalCount: totalCount < 0 ? items.length : totalCount,
      totalPages: totalPages,
    );

Employee sampleEmployee({
  String id = 'e1',
  String fullName = 'Ravi Kumar',
  bool isActive = true,
  WageType wageType = WageType.daily,
}) => Employee(
  id: id,
  fullName: fullName,
  role: 'Mason',
  phone: '+91 98450 22014',
  joiningDate: DateTime.utc(2024, 4),
  wageType: wageType,
  dailyRate: Decimal.fromInt(950),
  monthlySalary: Decimal.zero,
  effectiveDailyRate: Decimal.fromInt(950),
  hourlyOtRate: Decimal.fromInt(120),
  shiftOtRate: Decimal.zero,
  isActive: isActive,
  openAdvances: Decimal.zero,
  createdAtUtc: DateTime.utc(2026, 10, 26, 18),
  updatedAtUtc: DateTime.utc(2026, 10, 26, 18),
);

EmployeeDraft sampleDraft({
  String fullName = 'Ravi Kumar',
  WageType wageType = WageType.daily,
  Decimal? dailyRate,
  Decimal? monthlySalary,
  String? email,
}) => EmployeeDraft(
  fullName: fullName,
  role: 'Mason',
  email: email,
  joiningDate: DateTime.utc(2024, 4),
  wageType: wageType,
  dailyRate: dailyRate ?? Decimal.fromInt(950),
  monthlySalary: monthlySalary ?? Decimal.zero,
  hourlyOtRate: Decimal.fromInt(120),
  shiftOtRate: Decimal.zero,
  isActive: true,
);
