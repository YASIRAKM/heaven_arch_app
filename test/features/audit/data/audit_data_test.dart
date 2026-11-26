import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/data/datasources/audit_remote_data_source.dart';
import 'package:heavens_architecture/features/audit/data/models/audit_event_model.dart';
import 'package:heavens_architecture/features/audit/data/repositories/audit_repository_impl.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/mocks.dart';
import '../fixtures/audit_fixtures.dart';

class _MockRemote extends Mock implements AuditRemoteDataSource {}

void main() {
  group('AuditEventModel', () {
    test('reads the example payload into the entity', () {
      expect(AuditEventModel.fromJson(reopenedJson()).toEntity(), reopened);
    });

    test('keeps null optional fields', () {
      final model = AuditEventModel.fromJson(closedJson());

      expect(model.reason, isNull);
      expect(model.atUtc.isUtc, isTrue);
    });

    test('round-trips through toJson', () {
      final model = AuditEventModel.fromJson(reopenedJson());

      expect(
        AuditEventModel.fromJson(model.toJson()).toEntity(),
        model.toEntity(),
      );
    });

    test('a missing action is a malformed response', () {
      final json = reopenedJson()..remove('action');

      expect(
        () => AuditEventModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });

  group('AuditRemoteDataSourceImpl', () {
    late MockApiClient client;

    setUp(() {
      client = MockApiClient();
      when(
        () => client.get<Object>(
          any(),
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope([reopenedJson(), closedJson()]));
    });

    test('sends filters, paging and UTC instants as ISO strings', () async {
      final page = await AuditRemoteDataSourceImpl(client).getAuditEvents(
        AuditQuery(
          page: const PageRequest(page: 2, pageSize: 20),
          entityType: 'Project',
          entityId: 'p-1',
          action: 'project.',
          fromUtc: DateTime.utc(2026, 10, 1, 18, 30),
          toUtc: DateTime.utc(2026, 10, 31, 18, 29, 59, 999),
        ),
      );

      expect(page.items, hasLength(2));
      expect(page.totalCount, 23);
      verify(
        () => client.get<Object>(
          'audit',
          queryParameters: {
            'page': 2,
            'pageSize': 20,
            'entityType': 'Project',
            'entityId': 'p-1',
            'action': 'project.',
            'fromUtc': '2026-10-01T18:30:00.000Z',
            'toUtc': '2026-10-31T18:29:59.999Z',
          },
        ),
      ).called(1);
    });

    test('drops empty filters', () async {
      await AuditRemoteDataSourceImpl(
        client,
      ).getAuditEvents(const AuditQuery());

      verify(
        () => client.get<Object>(
          'audit',
          queryParameters: {'page': 1, 'pageSize': 25},
        ),
      ).called(1);
    });
  });

  group('AuditRepositoryImpl', () {
    late _MockRemote remote;

    setUpAll(() => registerFallbackValue(const AuditQuery()));

    setUp(() => remote = _MockRemote());

    test('maps models to entities', () async {
      when(() => remote.getAuditEvents(any())).thenAnswer(
        (_) async => Paged(
          items: [AuditEventModel.fromJson(reopenedJson())],
          page: 1,
          pageSize: 25,
          totalCount: 1,
          totalPages: 1,
        ),
      );

      final result = await AuditRepositoryImpl(
        remote,
      ).getAuditEvents(const AuditQuery());

      expect(result.getRight().toNullable()?.items, [reopened]);
    });

    for (final (code, status, type) in [
      (ApiErrorCodes.forbidden, 403, ForbiddenFailure),
      (ApiErrorCodes.unauthenticated, 401, UnauthorizedFailure),
      (ApiErrorCodes.validation, 400, ValidationFailure),
      (ApiErrorCodes.rateLimited, 429, RateLimitedFailure),
      (ApiErrorCodes.internalError, 500, ServerFailure),
    ]) {
      test('maps $code to $type', () async {
        when(() => remote.getAuditEvents(any())).thenThrow(
          ServerException('No', statusCode: status, code: code),
        );

        final result = await AuditRepositoryImpl(
          remote,
        ).getAuditEvents(const AuditQuery());

        expect(result.getLeft().toNullable().runtimeType, type);
      });
    }

    test('maps a network error to NetworkFailure', () async {
      when(
        () => remote.getAuditEvents(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await AuditRepositoryImpl(
        remote,
      ).getAuditEvents(const AuditQuery());

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });
}
