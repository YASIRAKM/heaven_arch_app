import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:heavens_architecture/features/audit/domain/entities/record_history_query.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';
import 'package:heavens_architecture/features/audit/domain/usecases/get_audit_events.dart';
import 'package:heavens_architecture/features/audit/domain/usecases/get_record_history.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/audit_fixtures.dart';

class _MockAuditRepository extends Mock implements AuditRepository {}

void main() {
  late _MockAuditRepository repository;

  setUpAll(() => registerFallbackValue(const AuditQuery()));

  setUp(() => repository = _MockAuditRepository());

  group('GetAuditEvents', () {
    test('returns the repository result unchanged', () async {
      final page = Right<Failure, Paged<AuditEvent>>(pageOf([reopened]));
      when(
        () => repository.getAuditEvents(any()),
      ).thenAnswer((_) async => page);

      final result = await GetAuditEvents(
        repository,
      ).call(const AuditQuery(action: 'project.'));

      expect(result, page);
      verify(
        () => repository.getAuditEvents(const AuditQuery(action: 'project.')),
      ).called(1);
    });

    test('passes a failure through', () async {
      const failure = Failure.forbidden(message: 'Owner or Administrator only');
      when(
        () => repository.getAuditEvents(any()),
      ).thenAnswer((_) async => const Left(failure));

      final result = await GetAuditEvents(repository).call(const AuditQuery());

      expect(result, const Left<Failure, Paged<AuditEvent>>(failure));
    });
  });

  group('GetRecordHistory', () {
    test(
      'asks for one record by trimmed type and id, keeping the page',
      () async {
        when(
          () => repository.getAuditEvents(any()),
        ).thenAnswer((_) async => Right(pageOf([reopened])));

        await GetRecordHistory(repository).call(
          const RecordHistoryQuery(
            entityType: ' Project ',
            entityId: ' p-1 ',
            page: PageRequest(page: 2),
          ),
        );

        verify(
          () => repository.getAuditEvents(
            const AuditQuery(
              page: PageRequest(page: 2),
              entityType: 'Project',
              entityId: 'p-1',
            ),
          ),
        ).called(1);
      },
    );

    test('refuses a blank id without calling the server', () async {
      final result = await GetRecordHistory(
        repository,
      ).call(const RecordHistoryQuery(entityType: 'Project', entityId: ' '));

      final failure = result.getLeft().toNullable();
      expect(failure, isA<ValidationFailure>());
      expect((failure! as ValidationFailure).fields.keys, ['entityId']);
      verifyNever(() => repository.getAuditEvents(any()));
    });

    test('refuses a blank entity type', () async {
      final result = await GetRecordHistory(
        repository,
      ).call(const RecordHistoryQuery(entityType: '', entityId: 'p-1'));

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.getAuditEvents(any()));
    });
  });
}
