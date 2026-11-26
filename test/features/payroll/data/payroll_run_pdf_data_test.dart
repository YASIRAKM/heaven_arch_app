import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/network/api_request_options.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_run_pdf_model.dart';
import 'package:heavens_architecture/features/payroll/data/repositories/payroll_run_repository_impl.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_run_pdf.dart';
import 'package:heavens_architecture/features/payroll/domain/params/payroll_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/mocks.dart';
import '../fixtures/payroll_payloads.dart';
import '../payroll_test_data.dart';

void main() {
  setUpAll(() {
    registerPayrollFallbacks();
    registerFallbackValue(const ApiRequestOptions());
  });

  group('PayrollRunPdfModel', () {
    test('reads ExportJobDto and maps it to the entity', () {
      final pdf = PayrollRunPdfModel.fromJson(exportJobJson()).toEntity();
      expect(pdf.exportId, 'x1');
      expect(pdf.status, PayrollExportStatus.completed);
      expect(pdf.fileName, 'payroll_20230206_20230212.pdf');
      expect(pdf.sizeBytes, 2048);
      expect(pdf.downloadUrl, '/api/v1/files/f1?token=abc');
      expect(pdf.expiresAtUtc, DateTime.utc(2023, 2, 14, 10));
      expect(pdf.expiresAtUtc.isUtc, isTrue);
    });

    test('keeps a failed job and its error as data', () {
      final pdf = PayrollRunPdfModel.fromJson(
        exportJobJson(status: 'Failed', downloadUrl: null, error: 'boom'),
      ).toEntity();
      expect(pdf.status, PayrollExportStatus.failed);
      expect(pdf.error, 'boom');
      expect(pdf.downloadUrl, isNull);
    });

    test('maps an unrecognised status to unknown', () {
      final pdf = PayrollRunPdfModel.fromJson(
        exportJobJson(status: 'Archived'),
      ).toEntity();
      expect(pdf.status, PayrollExportStatus.unknown);
    });

    test('request body asks for the PayrollRun PDF with every key', () {
      expect(PayrollRunPdfModel.requestJson('r1'), {
        'reportType': 'PayrollRun',
        'format': 'Pdf',
        'from': null,
        'to': null,
        'projectId': null,
        'vendorId': null,
        'employeeId': null,
        'vehicleId': null,
        'accountId': null,
        'quotationId': null,
        'settlementId': null,
        'payrollRunId': 'r1',
        'includeAttachments': false,
      });
    });
  });

  group('PayrollRemoteDataSourceImpl.exportRunPdf', () {
    late MockApiClient client;
    late PayrollRemoteDataSourceImpl source;

    setUp(() {
      client = MockApiClient();
      source = PayrollRemoteDataSourceImpl(client);
      when(
        () => client.post<Object>(
          'exports',
          data: any(named: 'data'),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((_) async => envelope(exportJobJson()));
    });

    test('posts the run to /exports with the idempotency key', () async {
      final job = await source.exportRunPdf('r1', idempotencyKey: testKey);

      expect(job.id, 'x1');
      final captured = verify(
        () => client.post<Object>(
          'exports',
          data: captureAny(named: 'data'),
          queryParameters: any(named: 'queryParameters'),
          options: captureAny(named: 'options'),
        ),
      ).captured;
      final body = captured[0] as Map<String, dynamic>;
      expect(body['reportType'], 'PayrollRun');
      expect(body['format'], 'Pdf');
      expect(body['payrollRunId'], 'r1');
      expect(
        (captured[1] as ApiRequestOptions).resolvedHeaders['Idempotency-Key'],
        'key-1',
      );
    });
  });

  group('PayrollRunRepositoryImpl.exportRunPdf', () {
    late MockPayrollRemoteDataSource remote;
    late PayrollRunRepositoryImpl repository;
    final params = ExportPayrollRunPdfParams(
      runId: 'r1',
      idempotencyKey: testKey,
    );

    setUp(() {
      remote = MockPayrollRemoteDataSource();
      repository = PayrollRunRepositoryImpl(remote);
    });

    test('returns the job as an entity', () async {
      when(
        () => remote.exportRunPdf('r1', idempotencyKey: testKey),
      ).thenAnswer((_) async => PayrollRunPdfModel.fromJson(exportJobJson()));

      final result = await repository.exportRunPdf(params);

      expect(
        result.fold((f) => throw StateError('$f'), (pdf) => pdf.exportId),
        'x1',
      );
    });

    test('maps FORBIDDEN to ForbiddenFailure', () async {
      when(() => remote.exportRunPdf('r1', idempotencyKey: testKey)).thenThrow(
        const ServerException(
          'No',
          statusCode: 403,
          code: ApiErrorCodes.forbidden,
        ),
      );

      final result = await repository.exportRunPdf(params);

      expect(
        result.fold((f) => f, (_) => throw StateError('Right')),
        isA<ForbiddenFailure>(),
      );
    });

    test('maps a network error to NetworkFailure', () async {
      when(
        () => remote.exportRunPdf('r1', idempotencyKey: testKey),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.exportRunPdf(params);

      expect(result, isA<Left<Failure, PayrollRunPdf>>());
      expect(
        result.fold((f) => f, (_) => throw StateError('Right')),
        isA<NetworkFailure>(),
      );
    });
  });
}
