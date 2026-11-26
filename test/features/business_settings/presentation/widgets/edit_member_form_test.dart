import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/edit_member_form.dart';

import '../../../../helpers/pump_app.dart';
import '../../fixtures/business_settings_fixtures.dart';

void main() {
  final inactive = supervisor.copyWith(isActive: false);

  Future<List<MemberUpdate>> pumpForm(
    WidgetTester tester,
    BusinessMember member,
  ) async {
    final submitted = <MemberUpdate>[];
    await tester.pumpApp(
      Scaffold(
        body: SingleChildScrollView(
          child: EditMemberForm(
            member: member,
            isSubmitting: false,
            onSubmit: submitted.add,
            onCancel: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return submitted;
  }

  Future<void> pickRole(WidgetTester tester, String label) async {
    await tester.tap(find.byType(DropdownButtonFormField<UserRole>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label).last);
    await tester.pumpAndSettle();
  }

  FilledButton saveButton(WidgetTester tester) => tester.widget<FilledButton>(
    find.widgetWithText(FilledButton, 'Save member'),
  );

  testWidgets('a role-only edit of an active member keeps it active', (
    tester,
  ) async {
    final submitted = await pumpForm(tester, supervisor);

    await pickRole(tester, 'Viewer');
    await tester.tap(find.text('Save member'));
    await tester.pump();

    expect(submitted, [
      MemberUpdate(
        userId: supervisor.userId,
        role: UserRole.viewer,
        isActive: true,
      ),
    ]);
  });

  testWidgets('an inactive member shows a warning and no preset state', (
    tester,
  ) async {
    await pumpForm(tester, inactive);

    expect(
      find.textContaining('The account or the membership may be disabled'),
      findsOneWidget,
    );
    expect(find.byType(SwitchListTile), findsNothing);
    expect(saveButton(tester).onPressed, isNull);
  });

  testWidgets(
    'a role-only edit of an inactive member does not send isActive by '
    'accident',
    (tester) async {
      final submitted = await pumpForm(tester, inactive);

      await pickRole(tester, 'Viewer');
      await tester.tap(find.text('Save member'));
      await tester.pump();

      expect(saveButton(tester).onPressed, isNull);
      expect(submitted, isEmpty);
    },
  );

  testWidgets('an inactive member is saved with the state the Owner chose', (
    tester,
  ) async {
    final submitted = await pumpForm(tester, inactive);

    await pickRole(tester, 'Viewer');
    await tester.tap(find.text('Active'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save member'));
    await tester.pump();

    expect(submitted, [
      MemberUpdate(
        userId: supervisor.userId,
        role: UserRole.viewer,
        isActive: true,
      ),
    ]);
  });

  testWidgets('an inactive member can be kept inactive explicitly', (
    tester,
  ) async {
    final submitted = await pumpForm(tester, inactive);

    await tester.tap(find.text('Inactive'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save member'));
    await tester.pump();

    expect(submitted.single.isActive, isFalse);
  });

  testWidgets('the inactive choice fits 320 wide at 2x text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpForm(tester, inactive);

    expect(tester.takeException(), isNull);
  });
}
