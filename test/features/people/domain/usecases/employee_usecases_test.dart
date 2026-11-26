import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/domain/entities/update_employee_params.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';
import 'package:heavens_architecture/features/people/domain/usecases/archive_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/count_employees.dart';
import 'package:heavens_architecture/features/people/domain/usecases/create_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/get_employee.dart';
import 'package:heavens_architecture/features/people/domain/usecases/get_employees.dart';
import 'package:heavens_architecture/features/people/domain/usecases/update_employee.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/people_fixtures.dart';
import '../../helpers/people_mocks.dart';

void main() {
  late MockEmployeeRepository repository;

  setUpAll(registerPeopleFallbacks);

  setUp(() => repository = MockEmployeeRepository());

  const offline = Failure.network();

  group('GetEmployees', () {
    test('returns the repository page unchanged', () async {
      final page = pageOf([sampleEmployee()]);
      const query = EmployeeListQuery(search: 'ravi');
      when(
        () => repository.getEmployees(query),
      ).thenAnswer((_) async => Right<Failure, Paged<Employee>>(page));

      final result = await GetEmployees(repository)(query);

      expect(result, Right<Failure, Paged<Employee>>(page));
    });

    test('returns the repository failure unchanged', () async {
      when(
        () => repository.getEmployees(any()),
      ).thenAnswer((_) async => const Left(offline));

      final result = await GetEmployees(repository)(const EmployeeListQuery());

      expect(result, const Left<Failure, Paged<Employee>>(offline));
    });
  });

  group('GetEmployee', () {
    test('returns the repository employee unchanged', () async {
      final employee = sampleEmployee();
      when(
        () => repository.getEmployee('e1'),
      ).thenAnswer((_) async => Right<Failure, Employee>(employee));

      final result = await GetEmployee(repository)('e1');

      expect(result, Right<Failure, Employee>(employee));
    });
  });

  group('CountEmployees', () {
    test('asks for one row and returns the total count', () async {
      when(() => repository.getEmployees(any())).thenAnswer(
        (_) async => Right<Failure, Paged<Employee>>(
          pageOf([sampleEmployee()], totalCount: 46, totalPages: 46),
        ),
      );

      final result = await CountEmployees(
        repository,
      )(const EmployeeListQuery(isActive: true, page: 3));

      expect(result, const Right<Failure, int>(46));
      final sent =
          verify(() => repository.getEmployees(captureAny())).captured.single
              as EmployeeListQuery;
      expect(sent, const EmployeeListQuery(isActive: true, pageSize: 1));
    });

    test('returns the repository failure', () async {
      when(
        () => repository.getEmployees(any()),
      ).thenAnswer((_) async => const Left(offline));

      final result = await CountEmployees(
        repository,
      )(const EmployeeListQuery());

      expect(result, const Left<Failure, int>(offline));
    });
  });

  group('CreateEmployee', () {
    test('sends a valid draft and returns the repository result', () async {
      final employee = sampleEmployee();
      when(
        () => repository.createEmployee(any()),
      ).thenAnswer((_) async => Right<Failure, Employee>(employee));

      final result = await CreateEmployee(repository)(sampleDraft());

      expect(result, Right<Failure, Employee>(employee));
      verify(() => repository.createEmployee(sampleDraft())).called(1);
    });

    test(
      'refuses a daily-wage draft without a rate, before any call',
      () async {
        final result = await CreateEmployee(
          repository,
        )(sampleDraft(dailyRate: Decimal.zero));

        final failure = result.getLeft().toNullable()! as ValidationFailure;
        expect(failure.fields.keys, contains('dailyRate'));
        verifyNever(() => repository.createEmployee(any()));
      },
    );
  });

  group('UpdateEmployee', () {
    test('sends a valid draft to the employee', () async {
      final employee = sampleEmployee();
      when(
        () => repository.updateEmployee('e1', any()),
      ).thenAnswer((_) async => Right<Failure, Employee>(employee));

      final result = await UpdateEmployee(
        repository,
      )(UpdateEmployeeParams(employeeId: 'e1', draft: sampleDraft()));

      expect(result, Right<Failure, Employee>(employee));
    });

    test('refuses a monthly draft without a salary', () async {
      final result = await UpdateEmployee(repository)(
        UpdateEmployeeParams(
          employeeId: 'e1',
          draft: sampleDraft(wageType: WageType.monthly),
        ),
      );

      final failure = result.getLeft().toNullable()! as ValidationFailure;
      expect(failure.fields.keys, contains('monthlySalary'));
      verifyNever(() => repository.updateEmployee(any(), any()));
    });
  });

  group('ArchiveEmployee', () {
    test('returns the repository result unchanged', () async {
      when(
        () => repository.archiveEmployee('e1'),
      ).thenAnswer((_) async => const Right(unit));

      final result = await ArchiveEmployee(repository)('e1');

      expect(result, const Right<Failure, Unit>(unit));
    });

    test('returns the repository failure unchanged', () async {
      const failure = Failure.forbidden(message: 'No.');
      when(
        () => repository.archiveEmployee('e1'),
      ).thenAnswer((_) async => const Left(failure));

      final result = await ArchiveEmployee(repository)('e1');

      expect(result, const Left<Failure, Unit>(failure));
    });
  });
}
