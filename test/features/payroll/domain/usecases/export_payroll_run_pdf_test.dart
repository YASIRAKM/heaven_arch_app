import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/domain/usecases/export_payroll_run_pdf.dart';
import 'package:mocktail/mocktail.dart';

import '../../payroll_test_data.dart';

void main() {
  late MockPayrollRunRepository runs;
  final params = ExportPayrollRunPdfParams(
    runId: 'r1',
    idempotencyKey: testKey,
  );
  final pdf = PayrollRunPdf(
    exportId: 'x1',
    status: PayrollExportStatus.completed,
    expiresAtUtc: DateTime.utc(2023, 2, 14),
    createdAtUtc: DateTime.utc(2023, 2, 13),
  );

  setUpAll(registerPayrollFallbacks);
  setUp(() => runs = MockPayrollRunRepository());

  test('delegates to the repository and returns its job', () async {
    when(
      () => runs.exportRunPdf(params),
    ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));

    final result = await ExportPayrollRunPdf(runs)(params);

    expect(result, Right<Failure, PayrollRunPdf>(pdf));
    verify(() => runs.exportRunPdf(params)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.forbidden(message: 'No');
    when(
      () => runs.exportRunPdf(params),
    ).thenAnswer((_) async => const Left<Failure, PayrollRunPdf>(failure));

    expect(
      await ExportPayrollRunPdf(runs)(params),
      const Left<Failure, PayrollRunPdf>(failure),
    );
  });
}
