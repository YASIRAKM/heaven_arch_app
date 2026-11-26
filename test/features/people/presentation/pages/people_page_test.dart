import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/people_fixtures.dart';
import '../../helpers/people_mocks.dart';
import '../../helpers/people_router.dart';

void main() {
  late MockEmployeeRepository repository;

  setUpAll(registerPeopleFallbacks);

  setUp(() {
    repository = MockEmployeeRepository();
    when(() => repository.getEmployees(any())).thenAnswer(
      (_) async => Right<Failure, Paged<Employee>>(
        pageOf([
          sampleEmployee(),
          sampleEmployee(id: 'e2', fullName: 'Naveen P.', isActive: false),
        ]),
      ),
    );
  });

  ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find
            .ancestor(
              of: find.text(label),
              matching: find.bySubtype<ButtonStyleButton>(),
            )
            .first,
      );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets('shows the directory at ${size.width.toInt()} wide', (
      tester,
    ) async {
      await pumpPeopleRoutes(
        tester,
        location: '/operations/people',
        repository: repository,
        size: size,
      );

      expect(find.text('People & crew'), findsWidgets);
      expect(find.text('Employee directory'), findsOneWidget);
      expect(find.text('Ravi Kumar'), findsWidgets);
      expect(find.text('Naveen P.'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a deep link applies the filter, search and page', (
    tester,
  ) async {
    await pumpPeopleRoutes(
      tester,
      location: '/operations/people?status=inactive&q=nav&page=2',
      repository: repository,
    );

    final sent = verify(() => repository.getEmployees(captureAny())).captured
        .whereType<EmployeeListQuery>()
        .firstWhere((q) => q.pageSize != 1);
    expect(sent.isActive, isFalse);
    expect(sent.search, 'nav');
    expect(sent.page, 2);
  });

  testWidgets('a filter chip goes into the URL', (tester) async {
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Active'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/operations/people?status=active');
  });

  testWidgets('search is debounced into the URL', (tester) async {
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
    );

    await tester.enterText(find.byType(TextField).first, 'ravi');
    await tester.pump(const Duration(milliseconds: 100));
    expect(locationOf(router), '/operations/people');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(locationOf(router), '/operations/people?q=ravi');
  });

  testWidgets('opening a row goes to the employee detail', (tester) async {
    final router = await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
    );

    await tester.tap(find.text('View details').first);
    await tester.pumpAndSettle();

    expect(locationOf(router), '/operations/people/e1');
  });

  testWidgets('a Site Supervisor cannot add employees', (tester) async {
    await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
      role: UserRole.siteSupervisor,
    );

    expect(buttonLabelled(tester, 'Add employee').onPressed, isNull);
  });

  testWidgets('an Owner opens the add employee form', (tester) async {
    await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
    );

    await tester.tap(find.text('Add employee').first);
    await tester.pumpAndSettle();

    expect(find.byType(RecordFormDialog), findsOneWidget);
    expect(find.text('Save employee'), findsOneWidget);
  });

  testWidgets('a failed load offers a retry', (tester) async {
    when(
      () => repository.getEmployees(any()),
    ).thenAnswer((_) async => const Left(Failure.network()));
    await pumpPeopleRoutes(
      tester,
      location: '/operations/people',
      repository: repository,
    );

    expect(find.text('Try again'), findsWidgets);
  });
}
