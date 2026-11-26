import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/session/user_role.dart';

void main() {
  test('starts with no role', () {
    final container = ProviderContainer.test();
    expect(container.read(currentUserRoleProvider), isNull);
  });

  test('publishes the role it is given', () {
    final container = ProviderContainer.test();
    container
        .read(currentUserRoleProvider.notifier)
        .update(UserRole.siteSupervisor);
    expect(container.read(currentUserRoleProvider), UserRole.siteSupervisor);
  });
}
