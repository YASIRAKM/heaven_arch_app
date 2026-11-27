import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';
import 'package:heavens_architecture/features/business_settings/presentation/pages/business_settings_page.dart';
import 'package:heavens_architecture/features/business_settings/presentation/providers/business_settings_controllers.dart';
import 'package:heavens_architecture/features/business_settings/presentation/providers/business_settings_providers.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_app.dart';
import '../fixtures/business_settings_fixtures.dart';

class _MockRepository extends Mock implements BusinessSettingsRepository {}

void main() {
  late _MockRepository repository;

  setUpAll(() {
    registerFallbackValue(draft);
    registerFallbackValue(newSupervisor);
    registerFallbackValue(
      const MemberUpdate(userId: 'u', role: UserRole.viewer, isActive: true),
    );
  });

  setUp(() {
    repository = _MockRepository();
    when(
      () => repository.getSettings(),
    ).thenAnswer((_) async => Right(settings));
    when(
      () => repository.getMembers(),
    ).thenAnswer((_) async => Right([owner, supervisor]));
  });

  group('controllers', () {
    ProviderContainer container() => ProviderContainer.test(
      overrides: [
        businessSettingsRepositoryProvider.overrideWithValue(repository),
      ],
    );

    test('BusinessSettingsController goes from loading to data', () async {
      final c = container();
      final sub = c.listen(businessSettingsControllerProvider, (_, _) {});
      addTearDown(sub.close);

      expect(c.read(businessSettingsControllerProvider).isLoading, isTrue);
      expect(await c.read(businessSettingsControllerProvider.future), settings);
    });

    test('BusinessMembersController goes from loading to error', () async {
      const failure = Failure.forbidden(message: 'Owner or Administrator');
      when(() => repository.getMembers()).thenAnswer(
        (_) async => const Left<Failure, List<BusinessMember>>(failure),
      );
      final c = container();
      final sub = c.listen(businessMembersControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await expectLater(
        c.read(businessMembersControllerProvider.future),
        throwsA(failure),
      );
      verify(() => repository.getMembers()).called(1);
    });

    test('a saved draft reloads the settings', () async {
      when(
        () => repository.updateSettings(any()),
      ).thenAnswer((_) async => Right(settings));
      final c = container();
      final sub = c.listen(businessSettingsControllerProvider, (_, _) {});
      final editor = c.listen(businessSettingsEditorProvider, (_, _) {});
      addTearDown(sub.close);
      addTearDown(editor.close);
      await c.read(businessSettingsControllerProvider.future);

      await c.read(businessSettingsEditorProvider.notifier).save(draft);
      await c.read(businessSettingsControllerProvider.future);

      expect(c.read(businessSettingsEditorProvider).value, settings);
      verify(() => repository.getSettings()).called(2);
    });

    test('a failed save keeps the failure as the error', () async {
      const failure = Failure.forbidden(message: 'Owner only');
      when(() => repository.updateSettings(any())).thenAnswer(
        (_) async => const Left<Failure, BusinessSettings>(failure),
      );
      final c = container();
      final editor = c.listen(businessSettingsEditorProvider, (_, _) {});
      addTearDown(editor.close);

      await c.read(businessSettingsEditorProvider.notifier).save(draft);

      expect(c.read(businessSettingsEditorProvider).error, failure);
    });

    test('a member change reloads the member list', () async {
      when(
        () => repository.updateMember(any()),
      ).thenAnswer((_) async => const Right(supervisor));
      final c = container();
      final list = c.listen(businessMembersControllerProvider, (_, _) {});
      final editor = c.listen(memberEditorProvider, (_, _) {});
      addTearDown(list.close);
      addTearDown(editor.close);
      await c.read(businessMembersControllerProvider.future);

      await c
          .read(memberEditorProvider.notifier)
          .change(
            MemberUpdate(
              userId: supervisor.userId,
              role: UserRole.viewer,
              isActive: true,
            ),
          );
      await c.read(businessMembersControllerProvider.future);

      expect(c.read(memberEditorProvider).value, supervisor);
      verify(() => repository.getMembers()).called(2);
    });
  });

  group('BusinessSettingsPage', () {
    Future<void> pumpPage(
      WidgetTester tester, {
      required UserRole role,
      Size size = const Size(1280, 1600),
    }) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        const BusinessSettingsPage(),
        overrides: [
          businessSettingsRepositoryProvider.overrideWithValue(repository),
          currentUserRoleProvider.overrideWithValue(role),
        ],
      );
      await tester.pumpAndSettle();
    }

    testWidgets('the Owner sees settings, members and edit actions', (
      tester,
    ) async {
      await pumpPage(tester, role: UserRole.owner);

      expect(find.text('Heaven Architecture'), findsOneWidget);
      expect(find.text('Monday'), findsOneWidget);
      expect(find.text('0.5 day'), findsOneWidget);
      expect(find.text('Postman Supervisor'), findsOneWidget);
      expect(find.text('Edit settings'), findsOneWidget);
      expect(find.text('Add member'), findsOneWidget);
    });

    testWidgets('an Administrator sees members without edit actions', (
      tester,
    ) async {
      await pumpPage(tester, role: UserRole.administrator);

      expect(find.text('Postman Supervisor'), findsOneWidget);
      expect(find.text('Edit settings'), findsNothing);
      expect(find.text('Add member'), findsNothing);
    });

    testWidgets('a Viewer sees settings only and members are not loaded', (
      tester,
    ) async {
      await pumpPage(tester, role: UserRole.viewer);

      expect(find.text('Heaven Architecture'), findsOneWidget);
      expect(find.text('Members and roles'), findsNothing);
      verifyNever(() => repository.getMembers());
    });

    testWidgets('a load failure offers a retry', (tester) async {
      when(() => repository.getSettings()).thenAnswer(
        (_) async => const Left(Failure.network()),
      );
      await pumpPage(tester, role: UserRole.owner);

      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('saving settings shows a server field error and keeps input', (
      tester,
    ) async {
      when(() => repository.updateSettings(any())).thenAnswer(
        (_) async => const Left(
          Failure.validation(
            message: 'One or more fields are invalid.',
            fields: {
              'timeZoneId': ['Unknown time zone.'],
            },
          ),
        ),
      );
      await pumpPage(tester, role: UserRole.owner);

      await tester.tap(find.text('Edit settings'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Time zone'),
        'Mars/Base',
      );
      await tester.ensureVisible(find.text('Save settings'));
      await tester.tap(find.text('Save settings'));
      await tester.pumpAndSettle();

      expect(find.text('Unknown time zone.'), findsOneWidget);
      expect(find.text('Mars/Base'), findsOneWidget);

      await tester.ensureVisible(
        find.widgetWithText(TextFormField, 'Time zone'),
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Time zone'),
        'Asia/Kolkata',
      );
      await tester.pumpAndSettle();
      expect(find.text('Unknown time zone.'), findsNothing);
    });

    testWidgets('add member checks email format inline', (tester) async {
      await pumpPage(tester, role: UserRole.owner);

      await tester.tap(find.text('Add member'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'not-an-email',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full name'),
        'Postman Supervisor',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Add member').last);
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid email address.'), findsOneWidget);
      verifyNever(() => repository.addMember(any()));
    });

    testWidgets('edit settings dialog fits 320 wide at 2x text', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpPage(tester, role: UserRole.owner, size: const Size(320, 800));

      await tester.tap(find.text('Edit settings'));
      await tester.pumpAndSettle();

      expect(find.text('Edit business settings'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('adding a member closes the dialog after the server confirms', (
      tester,
    ) async {
      when(
        () => repository.addMember(any()),
      ).thenAnswer((_) async => const Right(supervisor));
      await pumpPage(tester, role: UserRole.owner);

      await tester.tap(find.text('Add member'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'supervisor+1793039265@test.local',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Full name'),
        'Postman Supervisor',
      );
      await tester.tap(find.byType(DropdownButtonFormField<UserRole>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Site supervisor').last);
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Add member').last);
      await tester.pumpAndSettle();

      verify(() => repository.addMember(newSupervisor)).called(1);
      expect(find.text('Postman Supervisor added.'), findsOneWidget);
    });

    testWidgets('fits 320 wide at 2x text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpPage(tester, role: UserRole.owner, size: const Size(320, 800));

      expect(tester.takeException(), isNull);
    });
  });
}
