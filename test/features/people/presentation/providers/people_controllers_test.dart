import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/presentation/models/employee_counts.dart';
import 'package:heavens_architecture/features/people/presentation/providers/archive_employee_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_counts_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_detail_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/employee_list_controller.dart';
import 'package:heavens_architecture/features/people/presentation/providers/people_providers.dart';
import 'package:heavens_architecture/features/people/presentation/providers/save_employee_controller.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/people_fixtures.dart';
import '../../helpers/people_mocks.dart';

void main() {
  late MockEmployeeRepository repository;

  setUpAll(registerPeopleFallbacks);

  setUp(() => repository = MockEmployeeRepository());

  ProviderContainer container() => ProviderContainer.test(
    overrides: [employeeRepositoryProvider.overrideWithValue(repository)],
  );

  // Auto-dispose providers stay alive only while listened to.
  void keepAlive(ProviderContainer c, ProviderListenable<Object?> provider) {
    final sub = c.listen(provider, (_, _) {});
    addTearDown(sub.close);
  }

  void stubList(Paged<Employee> page) => when(
    () => repository.getEmployees(any()),
  ).thenAnswer((_) async => Right<Failure, Paged<Employee>>(page));

  group('EmployeeListController', () {
    const query = EmployeeListQuery(search: 'ravi', isActive: true);

    test('goes from loading to the page', () async {
      final page = pageOf([sampleEmployee()]);
      stubList(page);
      final c = container();
      keepAlive(c, employeeListControllerProvider(query));

      expect(c.read(employeeListControllerProvider(query)).isLoading, isTrue);
      final result = await c.read(employeeListControllerProvider(query).future);

      expect(result, page);
      verify(() => repository.getEmployees(query)).called(1);
    });

    test('goes from loading to the failure', () async {
      when(
        () => repository.getEmployees(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      keepAlive(c, employeeListControllerProvider(query));

      await expectLater(
        c.read(employeeListControllerProvider(query).future),
        throwsA(isA<NetworkFailure>()),
      );
      expect(c.read(employeeListControllerProvider(query)).hasError, isTrue);
    });
  });

  group('EmployeeDetailController', () {
    test('loads the employee from the id', () async {
      final employee = sampleEmployee();
      when(
        () => repository.getEmployee('e1'),
      ).thenAnswer((_) async => Right<Failure, Employee>(employee));
      final c = container();
      keepAlive(c, employeeDetailControllerProvider('e1'));

      expect(
        await c.read(employeeDetailControllerProvider('e1').future),
        employee,
      );
    });

    test('surfaces not found', () async {
      when(() => repository.getEmployee('missing')).thenAnswer(
        (_) async => const Left(Failure.notFound(message: 'Not found')),
      );
      final c = container();
      keepAlive(c, employeeDetailControllerProvider('missing'));

      await expectLater(
        c.read(employeeDetailControllerProvider('missing').future),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });

  group('EmployeeCountsController', () {
    test('counts active and inactive from the paging totals', () async {
      when(
        () => repository.getEmployees(
          const EmployeeListQuery(isActive: true, pageSize: 1),
        ),
      ).thenAnswer(
        (_) async => Right<Failure, Paged<Employee>>(
          pageOf(const [], totalCount: 46),
        ),
      );
      when(
        () => repository.getEmployees(
          const EmployeeListQuery(isActive: false, pageSize: 1),
        ),
      ).thenAnswer(
        (_) async => Right<Failure, Paged<Employee>>(
          pageOf(const [], totalCount: 3),
        ),
      );
      final c = container();
      keepAlive(c, employeeCountsControllerProvider);

      expect(
        await c.read(employeeCountsControllerProvider.future),
        const EmployeeCounts(active: 46, inactive: 3),
      );
    });

    test('fails when a count fails', () async {
      when(
        () => repository.getEmployees(any()),
      ).thenAnswer((_) async => const Left(Failure.network()));
      final c = container();
      keepAlive(c, employeeCountsControllerProvider);

      await expectLater(
        c.read(employeeCountsControllerProvider.future),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('SaveEmployeeController', () {
    test(
      'create reports the saved employee and refreshes the directory',
      () async {
        final employee = sampleEmployee();
        when(
          () => repository.createEmployee(any()),
        ).thenAnswer((_) async => Right<Failure, Employee>(employee));
        stubList(pageOf([employee]));
        final c = container();
        keepAlive(c, saveEmployeeControllerProvider);
        keepAlive(c, employeeListControllerProvider(const EmployeeListQuery()));
        await c.read(
          employeeListControllerProvider(const EmployeeListQuery()).future,
        );

        final pending = c
            .read(saveEmployeeControllerProvider.notifier)
            .create(sampleDraft());
        expect(c.read(saveEmployeeControllerProvider).isLoading, isTrue);
        await pending;

        expect(c.read(saveEmployeeControllerProvider).value, employee);
        await c.read(
          employeeListControllerProvider(const EmployeeListQuery()).future,
        );
        verify(() => repository.getEmployees(any())).called(2);
      },
    );

    test('edit sends the update and reports the employee', () async {
      final employee = sampleEmployee();
      when(
        () => repository.updateEmployee('e1', any()),
      ).thenAnswer((_) async => Right<Failure, Employee>(employee));
      final c = container();
      keepAlive(c, saveEmployeeControllerProvider);

      await c
          .read(saveEmployeeControllerProvider.notifier)
          .edit('e1', sampleDraft());

      expect(c.read(saveEmployeeControllerProvider).value, employee);
      verify(() => repository.updateEmployee('e1', sampleDraft())).called(1);
    });

    test('a failed save keeps the failure for the form', () async {
      const failure = Failure.validation(
        message: 'Invalid',
        fields: {
          'fullName': ['Required'],
        },
      );
      when(
        () => repository.createEmployee(any()),
      ).thenAnswer((_) async => const Left(failure));
      final c = container();
      keepAlive(c, saveEmployeeControllerProvider);

      await c
          .read(saveEmployeeControllerProvider.notifier)
          .create(sampleDraft());

      expect(c.read(saveEmployeeControllerProvider).error, failure);
    });

    test('reset clears a previous result', () async {
      when(() => repository.createEmployee(any())).thenAnswer(
        (_) async => Right<Failure, Employee>(sampleEmployee()),
      );
      final c = container();
      keepAlive(c, saveEmployeeControllerProvider);
      await c
          .read(saveEmployeeControllerProvider.notifier)
          .create(sampleDraft());

      c.read(saveEmployeeControllerProvider.notifier).reset();

      expect(c.read(saveEmployeeControllerProvider).value, isNull);
    });
  });

  group('ArchiveEmployeeController', () {
    test('reports true once the server confirms', () async {
      when(
        () => repository.archiveEmployee('e1'),
      ).thenAnswer((_) async => const Right(unit));
      final c = container();
      keepAlive(c, archiveEmployeeControllerProvider);

      await c.read(archiveEmployeeControllerProvider.notifier).archive('e1');

      expect(c.read(archiveEmployeeControllerProvider).value, isTrue);
    });

    test('keeps the failure when the server refuses', () async {
      const failure = Failure.forbidden(message: 'No.');
      when(
        () => repository.archiveEmployee('e1'),
      ).thenAnswer((_) async => const Left(failure));
      final c = container();
      keepAlive(c, archiveEmployeeControllerProvider);

      await c.read(archiveEmployeeControllerProvider.notifier).archive('e1');

      expect(c.read(archiveEmployeeControllerProvider).error, failure);
    });
  });
}
