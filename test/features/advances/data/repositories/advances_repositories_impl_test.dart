import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_models.dart';
import 'package:heavens_architecture/features/advances/data/models/advance_party_models.dart';
import 'package:heavens_architecture/features/advances/data/repositories/advances_repositories_impl.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockAdvancesRemoteDataSource remote;
  final key = IdempotencyKey('intent-1');

  setUpAll(() {
    registerFallbackValue(ClientAdvanceRequestModel(sampleReceiptDraft()));
    registerFallbackValue(EmployeeAdvanceRequestModel(sampleAdvanceDraft()));
    registerFallbackValue(key);
  });

  setUp(() => remote = MockAdvancesRemoteDataSource());

  group('ClientAdvancesRepositoryImpl', () {
    late ClientAdvancesRepositoryImpl repository;

    setUp(() => repository = ClientAdvancesRepositoryImpl(remote));

    test(
      'recordClientAdvance passes the key and returns the receipt',
      () async {
        when(
          () => remote.recordClientAdvance(projectId, any(), key),
        ).thenAnswer(
          (_) async => ClientAdvanceModel.fromJson(clientAdvanceJson()),
        );

        final result = await repository.recordClientAdvance(
          projectId: projectId,
          draft: sampleReceiptDraft(),
          key: key,
        );

        expect(result, Right<Failure, ClientAdvance>(sampleReceipt()));
        verify(
          () => remote.recordClientAdvance(projectId, any(), key),
        ).called(1);
      },
    );

    test('recordClientAdvance maps PROJECT_CLOSED to InvalidState', () async {
      when(() => remote.recordClientAdvance(projectId, any(), key)).thenThrow(
        const ServerException(
          'Project is closed.',
          statusCode: 409,
          code: 'PROJECT_CLOSED',
        ),
      );

      final failure = (await repository.recordClientAdvance(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: key,
      )).getLeft().toNullable();

      expect(failure, isA<InvalidStateFailure>());
      expect((failure! as InvalidStateFailure).code, 'PROJECT_CLOSED');
    });

    test('recordClientAdvance maps IDEMPOTENCY_CONFLICT to Conflict', () async {
      when(() => remote.recordClientAdvance(projectId, any(), key)).thenThrow(
        const ServerException(
          'Key reused with a different body.',
          statusCode: 409,
          code: 'IDEMPOTENCY_CONFLICT',
        ),
      );

      final failure = (await repository.recordClientAdvance(
        projectId: projectId,
        draft: sampleReceiptDraft(),
        key: key,
      )).getLeft().toNullable();

      expect((failure! as ConflictFailure).code, 'IDEMPOTENCY_CONFLICT');
    });

    test(
      'recordClientAdvance maps no cash account to a business rule',
      () async {
        when(() => remote.recordClientAdvance(projectId, any(), key)).thenThrow(
          const ServerException(
            'No cash or bank account exists.',
            statusCode: 400,
            code: 'BUSINESS_RULE_VIOLATION',
          ),
        );

        final failure = (await repository.recordClientAdvance(
          projectId: projectId,
          draft: sampleReceiptDraft(),
          key: key,
        )).getLeft().toNullable();

        expect(failure, isA<BusinessRuleFailure>());
      },
    );

    test('listClientAdvances maps NOT_FOUND for unassigned projects', () async {
      when(() => remote.listClientAdvances(projectId)).thenThrow(
        const ServerException('Not found.', statusCode: 404, code: 'NOT_FOUND'),
      );

      final result = await repository.listClientAdvances(projectId);

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });

    test('searchProjects and getProjectSummary map to entities', () async {
      when(() => remote.searchProjects(search: 'Green')).thenAnswer(
        (_) async =>
            onePage([AdvanceProjectModel.fromJson(advanceProjectJson())]),
      );
      when(() => remote.getProjectSummary(projectId)).thenAnswer(
        (_) async => AdvanceProjectSummaryModel.fromJson(projectDetailJson()),
      );

      final page = await repository.searchProjects(search: 'Green');
      final summary = await repository.getProjectSummary(projectId);

      expect(page.getRight().toNullable()!.items, [sampleAdvanceProject]);
      expect(summary, Right<Failure, AdvanceProjectSummary>(sampleSummary()));
    });
  });

  group('EmployeeAdvancesRepositoryImpl', () {
    late EmployeeAdvancesRepositoryImpl repository;

    setUp(() => repository = EmployeeAdvancesRepositoryImpl(remote));

    test('payEmployeeAdvance passes the key', () async {
      when(() => remote.payEmployeeAdvance(employeeId, any(), key)).thenAnswer(
        (_) async => EmployeeAdvanceModel.fromJson(employeeAdvanceJson()),
      );

      final result = await repository.payEmployeeAdvance(
        employeeId: employeeId,
        draft: sampleAdvanceDraft(),
        key: key,
      );

      expect(result, Right<Failure, EmployeeAdvance>(sampleAdvance()));
    });

    test(
      'payEmployeeAdvance maps an inactive employee to InvalidState',
      () async {
        when(() => remote.payEmployeeAdvance(employeeId, any(), key)).thenThrow(
          const ServerException(
            'Advances cannot be paid to an inactive employee.',
            statusCode: 409,
            code: 'INVALID_STATE',
          ),
        );

        final result = await repository.payEmployeeAdvance(
          employeeId: employeeId,
          draft: sampleAdvanceDraft(),
          key: key,
        );

        expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
      },
    );

    test('payEmployeeAdvance keeps validation fields', () async {
      when(() => remote.payEmployeeAdvance(employeeId, any(), key)).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          statusCode: 400,
          code: 'VALIDATION_ERROR',
          fields: {
            'amount': ["'Amount' must be greater than '0'."],
          },
        ),
      );

      final failure = (await repository.payEmployeeAdvance(
        employeeId: employeeId,
        draft: sampleAdvanceDraft(),
        key: key,
      )).getLeft().toNullable();

      expect((failure! as ValidationFailure).fields.keys, ['amount']);
    });

    test(
      'cancelEmployeeAdvance maps a recovered advance to InvalidState',
      () async {
        when(
          () => remote.cancelEmployeeAdvance(employeeId, 'ea-1', 'Duplicate'),
        ).thenThrow(
          const ServerException(
            'Only an open advance that is not part of a payroll payment can be '
            'cancelled.',
            statusCode: 409,
            code: 'INVALID_STATE',
          ),
        );

        final result = await repository.cancelEmployeeAdvance(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        );

        expect(result.getLeft().toNullable(), isA<InvalidStateFailure>());
      },
    );

    test('listEmployeeAdvances maps FORBIDDEN for supervisors', () async {
      when(() => remote.listEmployeeAdvances(employeeId)).thenThrow(
        const ServerException('Forbidden.', statusCode: 403, code: 'FORBIDDEN'),
      );

      final result = await repository.listEmployeeAdvances(employeeId);

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });

    test('getEmployee maps network errors', () async {
      when(
        () => remote.getEmployee(employeeId),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getEmployee(employeeId);

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });
  });

  group('CashAccountsRepositoryImpl', () {
    test('lists accounts', () async {
      when(remote.listCashAccounts).thenAnswer(
        (_) async => [CashAccountOptionModel.fromJson(cashAccountJson())],
      );

      final result = await CashAccountsRepositoryImpl(
        remote,
      ).listCashAccounts();

      expect(result.getRight().toNullable(), [sampleAccount]);
    });
  });
}
