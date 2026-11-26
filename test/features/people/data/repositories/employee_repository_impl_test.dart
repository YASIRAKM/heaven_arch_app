import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/people/data/models/employee_model.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/data/repositories/employee_repository_impl.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/people_fixtures.dart';
import '../../helpers/people_mocks.dart';

void main() {
  late MockEmployeeRemoteDataSource remote;
  late EmployeeRepositoryImpl repository;

  setUpAll(registerPeopleFallbacks);

  setUp(() {
    remote = MockEmployeeRemoteDataSource();
    repository = EmployeeRepositoryImpl(remote: remote);
  });

  ServerException serverError(String code, int status) =>
      ServerException('Server says no', code: code, statusCode: status);

  group('getEmployees', () {
    test('returns the mapped page', () async {
      when(() => remote.getEmployees(any())).thenAnswer(
        (_) async => pageOf([EmployeeModel.fromJson(employeeJson())]),
      );

      final result = await repository.getEmployees(const EmployeeListQuery());

      final page = result.getRight().toNullable()!;
      expect(page.items.single.fullName, 'Imran Khan');
      expect(page.totalCount, 1);
    });

    test('returns NetworkFailure when offline', () async {
      when(
        () => remote.getEmployees(any()),
      ).thenThrow(const NetworkException('offline'));

      final result = await repository.getEmployees(const EmployeeListQuery());

      expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    });

    test('returns ForbiddenFailure for a Viewer', () async {
      when(
        () => remote.getEmployees(any()),
      ).thenThrow(serverError(ApiErrorCodes.forbidden, 403));

      final result = await repository.getEmployees(const EmployeeListQuery());

      expect(result.getLeft().toNullable(), isA<ForbiddenFailure>());
    });
  });

  group('getEmployee', () {
    test('returns the entity', () async {
      when(
        () => remote.getEmployee('e1'),
      ).thenAnswer((_) async => EmployeeModel.fromJson(employeeJson()));

      final result = await repository.getEmployee('e1');

      expect(result.getRight().toNullable()!.id, employeeId);
    });

    test('returns NotFoundFailure for a missing employee', () async {
      when(
        () => remote.getEmployee('missing'),
      ).thenThrow(serverError(ApiErrorCodes.notFound, 404));

      final result = await repository.getEmployee('missing');

      expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    });
  });

  group('createEmployee', () {
    test('sends the draft as an EmployeeRequest', () async {
      when(
        () => remote.createEmployee(any()),
      ).thenAnswer((_) async => EmployeeModel.fromJson(employeeJson()));

      final result = await repository.createEmployee(sampleDraft());

      expect(result.isRight(), isTrue);
      final sent =
          verify(() => remote.createEmployee(captureAny())).captured.single
              as EmployeeRequestModel;
      expect(sent, EmployeeRequestModel.fromDraft(sampleDraft()));
    });

    test('returns ValidationFailure with the server fields', () async {
      when(() => remote.createEmployee(any())).thenThrow(
        const ServerException(
          'One or more fields are invalid.',
          code: ApiErrorCodes.validation,
          statusCode: 400,
          fields: {
            'dailyRate': ['A daily-wage employee needs a daily rate.'],
          },
        ),
      );

      final result = await repository.createEmployee(sampleDraft());

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, ['dailyRate']);
    });
  });

  group('updateEmployee', () {
    test('puts the draft to the employee', () async {
      when(
        () => remote.updateEmployee('e1', any()),
      ).thenAnswer((_) async => EmployeeModel.fromJson(employeeJson()));

      final result = await repository.updateEmployee('e1', sampleDraft());

      expect(result.isRight(), isTrue);
      verify(() => remote.updateEmployee('e1', any())).called(1);
    });

    test('returns ConflictFailure on a concurrent change', () async {
      when(
        () => remote.updateEmployee('e1', any()),
      ).thenThrow(serverError(ApiErrorCodes.conflict, 409));

      final result = await repository.updateEmployee('e1', sampleDraft());

      expect(result.getLeft().toNullable(), isA<ConflictFailure>());
    });
  });

  group('archiveEmployee', () {
    test('returns unit once the server confirms', () async {
      when(() => remote.archiveEmployee('e1')).thenAnswer((_) async {});

      final result = await repository.archiveEmployee('e1');

      expect(result, const Right<Failure, Unit>(unit));
    });

    test('returns ServerFailure for an unexpected error', () async {
      when(
        () => remote.archiveEmployee('e1'),
      ).thenThrow(serverError(ApiErrorCodes.internalError, 500));

      final result = await repository.archiveEmployee('e1');

      expect(result.getLeft().toNullable(), isA<ServerFailure>());
    });
  });
}
