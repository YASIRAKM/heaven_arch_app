import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/create_export.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/create_share.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_export.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/list_exports.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/list_shares.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/revoke_share.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/reports_fixtures.dart';
import '../../helpers/reports_mocks.dart';

void main() {
  late MockExportsRepository repository;

  setUpAll(registerReportsFallbacks);
  setUp(() => repository = MockExportsRepository());

  final key = IdempotencyKey('key-1');

  group('CreateExport', () {
    const valid = ExportRequest(
      reportType: ExportReportType.projectStatement,
      format: ExportFormat.xlsx,
      projectId: projectId,
    );

    test('sends the request with its key and returns the job', () async {
      final job = exportJob();
      when(
        () => repository.createExport(valid, idempotencyKey: key),
      ).thenAnswer((_) async => Right(job));

      final result = await CreateExport(repository)(
        CreateExportParams(request: valid, idempotencyKey: key),
      );

      expect(result.getRight().toNullable(), job);
      verify(() => repository.createExport(valid, idempotencyKey: key));
    });

    test('passes IDEMPOTENCY_CONFLICT through', () async {
      const conflict = Failure.conflict(
        message: 'Key reused',
        code: 'IDEMPOTENCY_CONFLICT',
      );
      when(
        () => repository.createExport(valid, idempotencyKey: key),
      ).thenAnswer((_) async => const Left(conflict));

      final result = await CreateExport(repository)(
        CreateExportParams(request: valid, idempotencyKey: key),
      );

      expect(result.getLeft().toNullable(), conflict);
    });

    test('rejects a statement without its id and sends nothing', () async {
      final result = await CreateExport(repository)(
        CreateExportParams(
          request: const ExportRequest(
            reportType: ExportReportType.projectStatement,
            format: ExportFormat.pdf,
          ),
          idempotencyKey: key,
        ),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(
        () => repository.createExport(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      );
    });
  });

  group('ListExports', () {
    test('returns the repository page unchanged', () async {
      final page = Paged(
        items: [exportJob()],
        page: 2,
        pageSize: 25,
        totalCount: 26,
        totalPages: 2,
      );
      when(
        () => repository.listExports(const PageRequest(page: 2)),
      ).thenAnswer((_) async => Right(page));

      final result = await ListExports(repository)(const PageRequest(page: 2));

      expect(result.getRight().toNullable(), page);
    });
  });

  group('GetExport', () {
    test('returns the job with its fresh link', () async {
      final job = exportJob();
      when(
        () => repository.getExport(exportId),
      ).thenAnswer((_) async => Right(job));

      expect(
        (await GetExport(repository)(exportId)).getRight().toNullable(),
        job,
      );
    });
  });

  group('ListShares', () {
    test('returns the repository list unchanged', () async {
      final links = [shareLink()];
      when(
        () => repository.listShares(),
      ).thenAnswer((_) async => Right(links));

      final result = await ListShares(repository)(const NoParams());

      expect(result.getRight().toNullable(), links);
    });
  });

  group('CreateShare', () {
    const valid = ShareRequest(exportId: exportId, expiresInHours: 24);

    test('returns the created link', () async {
      final link = shareLink();
      when(
        () => repository.createShare(valid),
      ).thenAnswer((_) async => Right(link));

      expect(
        (await CreateShare(repository)(valid)).getRight().toNullable(),
        link,
      );
    });

    test('passes INVALID_STATE through', () async {
      const invalid = Failure.invalidState(message: 'Export not completed');
      when(
        () => repository.createShare(valid),
      ).thenAnswer((_) async => const Left(invalid));

      final result = await CreateShare(repository)(valid);

      expect(result.getLeft().toNullable(), invalid);
    });

    test('rejects out-of-range hours without a request', () async {
      final result = await CreateShare(repository)(
        const ShareRequest(exportId: exportId, expiresInHours: 200),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.createShare(any()));
    });
  });

  group('RevokeShare', () {
    test('returns the repository result unchanged', () async {
      when(
        () => repository.revokeShare(shareId),
      ).thenAnswer((_) async => const Right(null));

      final result = await RevokeShare(repository)(shareId);

      expect(result.isRight(), isTrue);
      verify(() => repository.revokeShare(shareId));
    });
  });
}
