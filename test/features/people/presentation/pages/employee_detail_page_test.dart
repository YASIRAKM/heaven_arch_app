import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/shared/widgets/module/form/confirm_action_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/people_fixtures.dart';
import '../../helpers/people_mocks.dart';
import '../../helpers/people_router.dart';

void main() {
  late MockEmployeeRepository repository;

  setUpAll(registerPeopleFallbacks);

  setUp(() {
    repository = MockEmployeeRepository();
    when(
      () => repository.getEmployee('e1'),
    ).thenAnswer((_) async => Right<Failure, Employee>(sampleEmployee()));
    when(() => repository.getEmployees(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Employee>>(pageOf([sampleEmployee()])),
    );
  });

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets(
      'a deep link shows the employee at ${size.width.toInt()} wide',
      (
        tester,
      ) async {
        await pumpPeopleRoutes(
          tester,
          location: '/operations/people/e1',
          repository: repository,
          size: size,
        );

        expect(find.text('Ravi Kumar'), findsWidgets);
        expect(find.text('Identity & contact'), findsOneWidget);
        expect(find.text('Pay settings'), findsOneWidget);
        expect(tester.takeException(), isNull);
        verify(() => repository.getEmployee('e1')).called(1);
      },
    );
  }

  testWidgets('an unknown id shows not found with a way back', (tester) async {
    when(() => repository.getEmployee('missing')).thenAnswer(
      (_) async => const Left(Failure.notFound(message: 'Employee not found.')),
    );
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people/missing',
      repository: repository,
    );

    expect(find.text("Not found, or you don't have access."), findsOneWidget);
    await tester.tap(find.text('Back to People & crew'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/operations/people');
  });

  testWidgets('a Site Supervisor sees attendance but cannot edit', (
    tester,
  ) async {
    await pumpPeopleRoutes(
      tester,
      location: '/operations/people/e1',
      repository: repository,
      role: UserRole.siteSupervisor,
    );

    expect(find.text('View attendance'), findsOneWidget);
    expect(find.text('Edit employee'), findsNothing);
    expect(find.text('Deactivate & archive'), findsNothing);
    expect(find.text('Open payroll'), findsNothing);
  });

  testWidgets('View attendance hands off with the employee and a way back', (
    tester,
  ) async {
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people/e1',
      repository: repository,
    );

    await tester.tap(find.text('View attendance'));
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/operations/attendance');
    expect(uri.queryParameters['employeeId'], 'e1');
    expect(uri.queryParameters['returnTo'], '/operations/people/e1');
    expect(find.text('Attendance stand-in'), findsOneWidget);
  });

  testWidgets('archiving asks first, then returns to the directory', (
    tester,
  ) async {
    when(
      () => repository.archiveEmployee('e1'),
    ).thenAnswer((_) async => const Right(unit));
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people/e1',
      repository: repository,
    );

    await tester.tap(find.text('Deactivate & archive'));
    await tester.pumpAndSettle();
    expect(find.byType(ConfirmActionDialog), findsOneWidget);
    verifyNever(() => repository.archiveEmployee(any()));

    await tester.tap(
      find.descendant(
        of: find.byType(ConfirmActionDialog),
        matching: find.text('Deactivate & archive'),
      ),
    );
    await tester.pumpAndSettle();

    verify(() => repository.archiveEmployee('e1')).called(1);
    expect(locationOf(router), '/operations/people');
  });
}
