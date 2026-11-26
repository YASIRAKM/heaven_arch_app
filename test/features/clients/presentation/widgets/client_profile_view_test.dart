import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/clients/domain/entities/client.dart';
import 'package:heavens_architecture/features/clients/presentation/widgets/client_profile_view.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/clients_fixtures.dart';

void main() {
  Widget view({
    AsyncValue<Client>? client,
    AsyncValue<Paged<Project>>? projects,
    bool canManage = true,
    ValueChanged<Client>? onEdit,
    ValueChanged<Client>? onAddProject,
    ValueChanged<Project>? onOpenProject,
    VoidCallback? onBack,
    ReturnContext? returnContext,
  }) => Scaffold(
    body: ClientProfileView(
      client: client ?? AsyncData(sampleClient()),
      projects: projects ?? AsyncData(pageOf([sampleProject()])),
      canManage: canManage,
      returnContext: returnContext,
      onReturn: returnContext == null ? null : () {},
      onBackToList: onBack ?? () {},
      onRetry: () {},
      onRetryProjects: () {},
      onEdit: onEdit ?? (_) {},
      onArchive: (_) {},
      onAddProject: onAddProject ?? (_) {},
      onOpenProject: onOpenProject ?? (_) {},
      onProjectsPageChanged: (_) {},
    ),
  );

  Future<void> setSize(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  ButtonStyleButton button(WidgetTester tester, String label) =>
      tester.widget<ButtonStyleButton>(
        find
            .ancestor(
              of: find.text(label),
              matching: find.bySubtype<ButtonStyleButton>(),
            )
            .first,
      );

  for (final width in [400.0, 1280.0]) {
    group('at $width wide', () {
      testWidgets('shows identity, contact, notes and owned projects', (
        tester,
      ) async {
        await setSize(tester, width);
        await tester.pumpApp(view());

        // The page header upper-cases its "Client profile" eyebrow, and the
        // summary card has its own CLIENT PROFILE kicker (ModulePage.tsx:158,163).
        expect(find.text('CLIENT PROFILE'), findsNWidgets(2));
        expect(find.text('Northstar Homes'), findsWidgets);
        expect(find.text('aarav@northstarhomes.in'), findsOneWidget);
        expect(
          find.text('Prefers a weekly progress and cost summary.'),
          findsOneWidget,
        );
        expect(find.text('Greenfield Residence'), findsOneWidget);
        expect(
          find.text('New building · Whitefield · 3240 sq ft'),
          findsOneWidget,
        );
      });

      testWidgets('actions report the client', (tester) async {
        await setSize(tester, width);
        Client? edited;
        Client? addedFor;
        await tester.pumpApp(
          view(onEdit: (c) => edited = c, onAddProject: (c) => addedFor = c),
        );

        await tester.tap(find.text('Edit client'));
        await tester.tap(find.text('Add project').first);

        expect(edited?.id, 'c1');
        expect(addedFor?.id, 'c1');
      });

      testWidgets('opening a project reports it', (tester) async {
        await setSize(tester, width);
        Project? opened;
        await tester.pumpApp(view(onOpenProject: (p) => opened = p));

        await tester.tap(find.text('Greenfield Residence'));

        expect(opened?.id, 'p1');
      });

      testWidgets('an archived client shows why actions are off', (
        tester,
      ) async {
        await setSize(tester, width);
        await tester.pumpApp(
          view(client: AsyncData(sampleClient(isArchived: true))),
        );

        expect(find.textContaining('This client is archived'), findsOneWidget);
        expect(button(tester, 'Add project').onPressed, isNull);
        expect(button(tester, 'Archive client').onPressed, isNull);
      });
    });
  }

  testWidgets('without permission every write action is disabled', (
    tester,
  ) async {
    await setSize(tester, 1280);
    await tester.pumpApp(view(canManage: false));

    expect(button(tester, 'Edit client').onPressed, isNull);
    expect(button(tester, 'Archive client').onPressed, isNull);
    expect(button(tester, 'Add project').onPressed, isNull);
  });

  testWidgets('no owned projects shows the empty copy', (tester) async {
    await setSize(tester, 1280);
    await tester.pumpApp(view(projects: AsyncData(pageOf(const []))));

    expect(find.text('No owned projects yet'), findsOneWidget);
  });

  testWidgets('a failed projects load shows retry inside the card', (
    tester,
  ) async {
    await setSize(tester, 1280);
    await tester.pumpApp(
      view(
        projects: const AsyncError(Failure.network(), StackTrace.empty),
      ),
    );

    expect(find.text('Northstar Homes'), findsWidgets);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('not found offers a way back', (tester) async {
    await setSize(tester, 1280);
    var back = false;
    await tester.pumpApp(
      view(
        client: const AsyncError(
          Failure.notFound(message: 'Client not found.'),
          StackTrace.empty,
        ),
        onBack: () => back = true,
      ),
    );

    await tester.tap(find.text('Back to clients'));

    expect(back, isTrue);
  });

  testWidgets('shows the return link after a handoff', (tester) async {
    await setSize(tester, 1280);
    await tester.pumpApp(
      view(
        returnContext: const ReturnContext(
          path: '/projects/p1/workspace',
          label: 'Greenfield Residence',
        ),
      ),
    );

    expect(find.textContaining('Back to Greenfield Residence'), findsOneWidget);
  });

  testLayoutMatrix('ClientProfileView', view);
}
