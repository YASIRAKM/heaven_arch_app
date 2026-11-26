import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_deduction_model.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_detail_model.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_deduction.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_detail.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_deduction_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_run_repository.dart';
import 'package:mocktail/mocktail.dart';

import 'fixtures/payroll_payloads.dart';

class MockPayrollRunRepository extends Mock implements PayrollRunRepository {}

class MockPayrollDeductionRepository extends Mock
    implements PayrollDeductionRepository {}

class MockPayrollLookupRepository extends Mock
    implements PayrollLookupRepository {}

class MockPayrollRemoteDataSource extends Mock
    implements PayrollRemoteDataSource {}

final testKey = IdempotencyKey('key-1');

/// Entities built from the real payloads, so every test agrees with the wire.
PayrollRunDetail runDetail({String status = 'Draft'}) =>
    PayrollRunDetailModel.fromJson(runDetailJson(status: status)).toEntity();

PayrollDeduction deduction({String? appliedToPaymentId}) =>
    PayrollDeductionModel.fromJson(
      deductionJson(appliedToPaymentId: appliedToPaymentId),
    ).toEntity();

Paged<T> onePage<T>(List<T> items) => Paged<T>(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: items.isEmpty ? 0 : 1,
);

/// Registers mocktail fallbacks for every custom type used with `any()`.
void registerPayrollFallbacks() {
  registerFallbackValue(testKey);
  registerFallbackValue(const ListPayrollRunsParams());
  registerFallbackValue(const ListPayrollDeductionsParams());
  registerFallbackValue(const PageRequest());
  registerFallbackValue(
    GeneratePayrollParams(
      weekStart: DateTime.utc(2023, 2, 6),
      idempotencyKey: testKey,
    ),
  );
  registerFallbackValue(
    ApprovePayrollRunParams(runId: 'r', idempotencyKey: testKey),
  );
  registerFallbackValue(
    ExportPayrollRunPdfParams(runId: 'r', idempotencyKey: testKey),
  );
  registerFallbackValue(
    MarkPayrollPaymentPaidParams(
      paymentId: 'p',
      mode: PayrollPaymentMode.cash,
      idempotencyKey: testKey,
    ),
  );
  registerFallbackValue(
    const CancelPayrollPaymentParams(paymentId: 'p', reason: 'r'),
  );
  final input = PayrollDeductionInput(
    employeeId: 'e',
    deductionDate: DateTime.utc(2023, 2, 7),
    amount: Decimal.one,
    reason: 'r',
    isApproved: true,
  );
  registerFallbackValue(input);
  registerFallbackValue(
    UpdatePayrollDeductionParams(deductionId: 'd', input: input),
  );
}
