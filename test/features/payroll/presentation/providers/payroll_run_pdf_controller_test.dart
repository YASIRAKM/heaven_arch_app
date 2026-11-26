import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_providers.dart';
import 'package:heavens_architecture/features/payroll/presentation/providers/payroll_run_pdf_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../payroll_test_data.dart';

void main() {
  late MockPayrollRunRepository runs;
  late ProviderContainer c;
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

  setUp(() {
    runs = MockPayrollRunRepository();
    c = ProviderContainer.test(
      overrides: [payrollRunRepositoryProvider.overrideWithValue(runs)],
    )..listen(payrollRunPdfControllerProvider, (_, _) {});
  });

  test('goes loading then data with the server answer', () async {
    when(
      () => runs.exportRunPdf(params),
    ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));
    final notifier = c.read(payrollRunPdfControllerProvider.notifier);

    final future = notifier.export(params);
    expect(
      c.read(payrollRunPdfControllerProvider),
      isA<AsyncLoading<Object?>>(),
    );
    await future;

    expect(c.read(payrollRunPdfControllerProvider).value, pdf);
  });

  test('goes loading then error with the failure', () async {
    when(() => runs.exportRunPdf(params)).thenAnswer(
      (_) async => const Left<Failure, PayrollRunPdf>(Failure.network()),
    );
    final notifier = c.read(payrollRunPdfControllerProvider.notifier);

    final future = notifier.export(params);
    expect(c.read(payrollRunPdfControllerProvider).isLoading, isTrue);
    await future;

    expect(
      c.read(payrollRunPdfControllerProvider).error,
      isA<NetworkFailure>(),
    );
  });

  test('ignores a second request while one is in flight', () async {
    when(
      () => runs.exportRunPdf(params),
    ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));
    final notifier = c.read(payrollRunPdfControllerProvider.notifier);

    await Future.wait([notifier.export(params), notifier.export(params)]);

    verify(() => runs.exportRunPdf(params)).called(1);
  });

  test('reset clears a previous answer', () async {
    when(
      () => runs.exportRunPdf(params),
    ).thenAnswer((_) async => Right<Failure, PayrollRunPdf>(pdf));
    final notifier = c.read(payrollRunPdfControllerProvider.notifier);
    await notifier.export(params);

    notifier.reset();

    expect(c.read(payrollRunPdfControllerProvider).value, isNull);
  });
}
