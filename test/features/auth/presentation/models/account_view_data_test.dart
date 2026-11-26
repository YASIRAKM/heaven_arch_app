import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/auth/presentation/models/account_view_data.dart';

AccountViewData named(String name) => AccountViewData(
  fullName: name,
  email: 'a@b.c',
  roleLabel: 'Owner',
  businessName: 'B',
  hasOtherBusinesses: false,
);

void main() {
  test('uses the first and last initials', () {
    expect(named('Asha Rani Menon').initials, 'AM');
  });

  test('uses one initial for a single name', () {
    expect(named('asha').initials, 'A');
  });

  test('copes with extra spaces', () {
    expect(named('  asha   menon ').initials, 'AM');
  });

  test('falls back when the name is blank', () {
    expect(named('   ').initials, '?');
  });
}
