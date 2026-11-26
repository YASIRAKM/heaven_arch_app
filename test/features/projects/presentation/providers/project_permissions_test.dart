import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/project_permissions.dart';

void main() {
  test('owner can manage, reopen and draft bills', () {
    const p = ProjectPermissions(UserRole.owner);

    expect([p.canManage, p.canReopen, p.canDraftBills], [true, true, true]);
  });

  test('administrator manages but cannot reopen (Owner only)', () {
    const p = ProjectPermissions(UserRole.administrator);

    expect(p.canManage, isTrue);
    expect(p.canReopen, isFalse);
    expect(p.canViewSettlements, isTrue);
  });

  test('site supervisor may only draft bills', () {
    const p = ProjectPermissions(UserRole.siteSupervisor);

    expect(p.canManage, isFalse);
    expect(p.canDraftBills, isTrue);
    expect(p.canViewSettlements, isFalse);
  });

  for (final role in [UserRole.viewer, UserRole.unknown, null]) {
    test('$role is read-only', () {
      final p = ProjectPermissions(role);

      expect(
        [p.canManage, p.canReopen, p.canDraftBills],
        [false, false, false],
      );
    });
  }

  for (final (role, allowed) in [
    (UserRole.owner, true),
    (UserRole.administrator, true),
    (UserRole.siteSupervisor, true),
    (UserRole.viewer, false),
    (null, false),
  ]) {
    test('$role ${allowed ? 'may' : 'may not'} upload plan files', () {
      expect(ProjectPermissions(role).canUploadPlans, allowed);
    });
  }
}
