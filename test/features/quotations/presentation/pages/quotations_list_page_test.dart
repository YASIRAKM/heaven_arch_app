import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_summary.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_builder_dialog.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/quotation_fixtures.dart';
import '../../helpers/quotations_router.dart';
import '../../quotation_mocks.dart';

const _listOfProject = '/money/quotations?projectId=$projectId';

void main() {
  late MockQuotationsRepository repository;

  setUpAll(registerQuotationFallbacks);

  setUp(() => repository = stubbedRepository());

  ButtonStyleButton buttonLabelled(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text(label),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      );

  for (final size in const [Size(400, 900), Size(1280, 900)]) {
    testWidgets(
      "shows the project's quotations at ${size.width.toInt()} wide",
      (tester) async {
        await pumpQuotationsRoutes(
          tester,
          location: _listOfProject,
          repository: repository,
          size: size,
        );

        expect(find.text('Quotations & variations'), findsWidgets);
        expect(find.text('Awaiting review'), findsOneWidget);
        // Compact widths build the rows lazily below the header and filters.
        await tester.scrollUntilVisible(
          find.text('QT-2049 · Electrical variation'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('QT-2043 · Initial'), findsWidgets);
        expect(find.text('QT-2049 · Electrical variation'), findsWidgets);
        verify(() => repository.getProjectQuotations(projectId)).called(1);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'asks for a project first at ${size.width.toInt()} wide',
      (tester) async {
        await pumpQuotationsRoutes(
          tester,
          location: '/money/quotations',
          repository: repository,
          size: size,
        );

        expect(find.text('Choose a project'), findsWidgets);
        verifyNever(() => repository.getProjectQuotations(any()));
        expect(buttonLabelled(tester, 'Create quotation').onPressed, isNull);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('a status in the URL narrows the rows', (tester) async {
    await pumpQuotationsRoutes(
      tester,
      location: '$_listOfProject&status=draft',
      repository: repository,
    );

    expect(find.text('QT-2049 · Electrical variation'), findsWidgets);
    expect(find.text('QT-2043 · Initial'), findsNothing);
  });

  testWidgets('choosing a filter puts it in the URL', (tester) async {
    final router = await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Submitted'));
    await tester.pumpAndSettle();

    expect(locationOf(router), '$_listOfProject&status=submitted');
  });

  testWidgets('searching narrows rows by number or title', (tester) async {
    await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    await tester.enterText(find.byType(TextField).last, 'electrical');
    await tester.pumpAndSettle();

    expect(find.text('QT-2049 · Electrical variation'), findsWidgets);
    expect(find.text('QT-2043 · Initial'), findsNothing);
  });

  testWidgets('a failed load shows the message with a retry', (tester) async {
    when(() => repository.getProjectQuotations(any())).thenAnswer(
      (_) async => const Left<Failure, List<QuotationSummary>>(
        Failure.network(),
      ),
    );

    await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    expect(find.text('No internet connection'), findsWidgets);
    await tester.tap(find.text('Try again').first);
    await tester.pumpAndSettle();
    verify(() => repository.getProjectQuotations(projectId)).called(2);
  });

  testWidgets('opening a row goes to its detail with a way back', (
    tester,
  ) async {
    final router = await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    await tester.tap(find.text('Review details').first);
    await tester.pumpAndSettle();

    final uri = Uri.parse(locationOf(router));
    expect(uri.path, '/money/quotations/$quotationId');
    expect(uri.queryParameters['returnTo'], _listOfProject);
    verify(() => repository.getQuotation(quotationId)).called(1);
  });

  for (final role in [UserRole.siteSupervisor, UserRole.viewer, null]) {
    testWidgets('${role?.name ?? 'no session'} cannot create quotations', (
      tester,
    ) async {
      await pumpQuotationsRoutes(
        tester,
        location: _listOfProject,
        repository: repository,
        role: role,
      );

      expect(find.text('Create quotation'), findsNothing);
    });
  }

  testWidgets('an owner creates a draft from a template and opens it', (
    tester,
  ) async {
    final saved = quotation(id: 'new-quotation');
    when(() => repository.createQuotation(any(), any())).thenAnswer(
      (_) async => Right<Failure, Quotation>(saved),
    );
    final router = await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    await tester.tap(find.text('Create quotation').first);
    await tester.pumpAndSettle();
    expect(find.byType(QuotationBuilderDialog), findsOneWidget);

    await tester.tap(find.textContaining('Residential construction (sample)'));
    await tester.pumpAndSettle();
    final title = find.descendant(
      of: find.byWidgetPredicate(
        (w) => w is LabeledTextField && w.label == 'Title',
      ),
      matching: find.byType(EditableText),
    );
    await tester.enterText(title, 'G+1 residence');
    await tester.tap(find.text('Save draft'));
    await tester.pumpAndSettle();

    final captured = verify(
      () => repository.createQuotation(projectId, captureAny()),
    ).captured;
    final draft = captured.single as QuotationDraft;
    expect(draft.title, 'G+1 residence');
    expect(draft.phases.single.name, 'RCC Belt');
    expect(find.byType(QuotationBuilderDialog), findsNothing);
    expect(
      Uri.parse(locationOf(router)).path,
      '/money/quotations/new-quotation',
    );
  });

  testWidgets('a refused create keeps the builder open with the message', (
    tester,
  ) async {
    when(() => repository.createQuotation(any(), any())).thenAnswer(
      (_) async => const Left<Failure, Quotation>(
        Failure.invalidState(message: 'The project is closed.'),
      ),
    );
    await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: repository,
    );

    await tester.tap(find.text('Create quotation').first);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Residential construction (sample)'));
    await tester.pumpAndSettle();
    final title = find.descendant(
      of: find.byWidgetPredicate(
        (w) => w is LabeledTextField && w.label == 'Title',
      ),
      matching: find.byType(EditableText),
    );
    await tester.enterText(title, 'G+1 residence');
    await tester.tap(find.text('Save draft'));
    await tester.pumpAndSettle();

    expect(find.byType(QuotationBuilderDialog), findsOneWidget);
    expect(find.text('The project is closed.'), findsOneWidget);
    expect(find.text('G+1 residence'), findsOneWidget);
  });

  testWidgets('a closed project disables create with a reason', (
    tester,
  ) async {
    final closed = stubbedRepository(projectClosed: true);
    await pumpQuotationsRoutes(
      tester,
      location: _listOfProject,
      repository: closed,
    );

    expect(buttonLabelled(tester, 'Create quotation').onPressed, isNull);
    verify(() => closed.getProject(projectId)).called(1);
  });

  testWidgets(
    'create resolves project name from quotationProjectProvider when absent '
    'from project options',
    (tester) async {
      when(
        () => repository.searchProjects(any()),
      ).thenAnswer(
        (_) async => const Right(
          Paged(
            items: [],
            page: 1,
            pageSize: 200,
            totalCount: 0,
            totalPages: 1,
          ),
        ),
      );
      await pumpQuotationsRoutes(
        tester,
        location: _listOfProject,
        repository: repository,
      );

      await tester.tap(find.text('Create quotation').first);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Greenfield Residence · Northstar Homes'),
        findsOneWidget,
      );
    },
  );
}
