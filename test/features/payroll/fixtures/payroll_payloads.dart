// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (payroll entries, 2026-10-26 Postman run). Arrays there are truncated
// ("… 2 more"); only the shown elements are used.

Map<String, dynamic> runJson({
  String status = 'Draft',
  int paidCount = 0,
  Object totalNetPay = 1740.0,
}) => {
  'id': '7f2559c3-3f4a-4d00-a924-f0e60029e0fb',
  'weekStart': '2023-02-06',
  'weekEnd': '2023-02-12',
  'status': status,
  'totalRegularPay': 2250.0,
  'totalOtPay': 640.0,
  'totalAdvances': 1000.0,
  'totalDeductions': 150.0,
  'totalNetPay': totalNetPay,
  'paymentCount': 1,
  'paidCount': paidCount,
  'generatedAtUtc': '2026-10-26T18:27:56.080383Z',
  'approvedByUserId': null,
  'approvedAtUtc': null,
  'notes': 'Postman run',
};

Map<String, dynamic> paymentJson({
  String status = 'Pending',
  String? paymentMode,
  String? paidDate,
}) => {
  'id': '8d530aca-99fc-4c0a-9e66-f25c839bc18b',
  'payrollRunId': '7f2559c3-3f4a-4d00-a924-f0e60029e0fb',
  'employeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
  'employeeName': 'Imran Khan',
  'wageType': 'Daily',
  'dailyRate': 900.0,
  'hourlyOtRate': 120.0,
  'shiftOtRate': 400.0,
  'payee': 'UPI imran@upi',
  'payableUnits': 2.5,
  'regularPay': 2250.0,
  'overtimeHours': 2.0,
  'overtimeShifts': 1.0,
  'otPay': 640.0,
  'grossPay': 2890.0,
  'advances': 1000.0,
  'deductions': 150.0,
  'netPay': 1740.0,
  'calculationNotes': 'units 2.50 × 900.00; OT 2.00h × 120.00.',
  'attendanceIds': [
    '9ee6a484-1563-417c-b700-1a733ab05065',
    'cc77aeeb-865c-4fca-a9d9-3590a6c88953',
  ],
  'allocations': [
    {
      'projectId': '70b27364-8028-4379-9020-30ca5a48c4ce',
      'units': 2.5,
      'overtimeHours': 2.0,
      'overtimeShifts': 1.0,
      'amount': 2890.0,
    },
  ],
  'status': status,
  'paidDate': paidDate,
  'paidAtUtc': paidDate == null ? null : '2026-10-26T18:27:56.535868Z',
  'paymentMode': paymentMode,
  'cashAccountId': paymentMode == null
      ? null
      : '44444444-4444-4444-8444-444444444441',
  'paymentReference': paymentMode == null ? null : 'UPI-1793039277',
  'cancelledAtUtc': null,
  'cancelReason': null,
};

Map<String, dynamic> runDetailJson({String status = 'Draft'}) => {
  'run': runJson(status: status),
  'payments': [paymentJson()],
};

Map<String, dynamic> deductionJson({String? appliedToPaymentId}) => {
  'id': 'e2f5fa02-ceec-487b-88ad-717014609a93',
  'employeeId': 'ab913b79-4a03-46b4-adb9-29f54ca66588',
  'employeeName': 'Imran Khan',
  'deductionDate': '2023-02-07',
  // An integer amount, as POST returned it (`100`), and a double on GET.
  'amount': 150,
  'reason': 'Damaged tool',
  'isApproved': true,
  'appliedToPaymentId': appliedToPaymentId,
  'createdAtUtc': '2026-10-26T18:27:55.6663884Z',
};

Map<String, dynamic> employeeJson() => {
  'id': 'f1000000-0000-4000-8000-000000000002',
  'fullName': 'Imran Khan',
  'role': 'Mason / Driver',
  'phone': '9845000003',
  'email': null,
  'joiningDate': '2026-01-10',
  'wageType': 'Daily',
  'dailyRate': 900.0,
  'monthlySalary': 0.0,
  'effectiveDailyRate': 900.0,
  'hourlyOtRate': 120.0,
  'shiftOtRate': 400.0,
  'payeeDetails': 'UPI imran@upi',
  'isActive': true,
  'notes': null,
  'openAdvances': 0,
  'createdAtUtc': '2026-10-26T18:04:48.480057Z',
  'updatedAtUtc': '2026-10-26T18:04:48.480057Z',
};

Map<String, dynamic> cashAccountJson() => {
  'id': '44444444-4444-4444-8444-444444444441',
  'name': 'Cash in hand',
  'type': 'Cash',
  'openingBalance': 0.0,
  'openingDate': '2026-09-01',
  'isDefault': true,
  'isActive': true,
  'currentBalance': 645610.0,
};

Map<String, dynamic> pagedEnvelope(List<Map<String, dynamic>> items) => {
  'data': items,
  'meta': {
    'page': 1,
    'pageSize': 25,
    'totalCount': items.length,
    'totalPages': 1,
  },
};

Map<String, dynamic> envelope(Object? data) => {
  'data': data,
  'meta': <String, dynamic>{},
};

/// An `ExportJobDto` for a payroll run PDF, as `POST /exports` returns it.
Map<String, dynamic> exportJobJson({
  String status = 'Completed',
  String? downloadUrl = '/api/v1/files/f1?token=abc',
  String? error,
}) => {
  'id': 'x1',
  'reportType': 'PayrollRun',
  'format': 'Pdf',
  'status': status,
  'fileName': 'payroll_20230206_20230212.pdf',
  'sizeBytes': 2048,
  'downloadUrl': downloadUrl,
  'expiresAtUtc': '2023-02-14T10:00:00Z',
  'error': error,
  'createdAtUtc': '2023-02-13T10:00:00Z',
  'completedAtUtc': '2023-02-13T10:00:01Z',
};
