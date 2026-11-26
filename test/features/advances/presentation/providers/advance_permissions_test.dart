import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/advances/presentation/providers/advance_permissions.dart';

void main() {
  for (final role in [UserRole.owner, UserRole.administrator]) {
    test('$role may record, pay, cancel and see accounts', () {
      final p = AdvancePermissions(role);

      expect(
        [
          p.canRecordClientReceipt,
          p.canPayEmployeeAdvance,
          p.canCancelEmployeeAdvance,
          p.canViewEmployeeAdvances,
          p.canSeeCashAccounts,
        ],
        everyElement(isTrue),
      );
    });
  }

  for (final role in [
    UserRole.siteSupervisor,
    UserRole.viewer,
    UserRole.unknown,
    null,
  ]) {
    test('$role has no advance authority', () {
      final p = AdvancePermissions(role);

      expect(
        [
          p.canRecordClientReceipt,
          p.canPayEmployeeAdvance,
          p.canCancelEmployeeAdvance,
          p.canViewEmployeeAdvances,
          p.canSeeCashAccounts,
        ],
        everyElement(isFalse),
      );
    });
  }
}
