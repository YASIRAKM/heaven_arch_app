import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';
import 'package:heavens_architecture/features/people/domain/validation/employee_draft_validator.dart';

import '../../fixtures/people_fixtures.dart';

// Mirrors EmployeeRequestValidator in
// ../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Employees/EmployeeContracts.cs.
void main() {
  test('a complete daily-wage draft is valid', () {
    expect(EmployeeDraftValidator.validate(sampleDraft()), isEmpty);
  });

  test('a blank name is refused', () {
    final errors = EmployeeDraftValidator.validate(sampleDraft(fullName: ' '));

    expect(errors.keys, ['fullName']);
  });

  test('a name over 200 characters is refused', () {
    final errors = EmployeeDraftValidator.validate(
      sampleDraft(fullName: 'a' * 201),
    );

    expect(errors.keys, ['fullName']);
  });

  test('a daily-wage employee needs a daily rate above zero', () {
    final errors = EmployeeDraftValidator.validate(
      sampleDraft(dailyRate: Decimal.zero),
    );

    expect(errors['dailyRate'], [
      'A daily-wage employee needs a daily rate.',
    ]);
  });

  test('a monthly employee needs a salary but no daily rate', () {
    final errors = EmployeeDraftValidator.validate(
      sampleDraft(
        wageType: WageType.monthly,
        dailyRate: Decimal.zero,
        monthlySalary: Decimal.fromInt(26000),
      ),
    );

    expect(errors, isEmpty);
  });

  test('negative rates are refused', () {
    final errors = EmployeeDraftValidator.validate(
      sampleDraft(monthlySalary: Decimal.fromInt(-1)),
    );

    expect(errors['monthlySalary'], ['Enter zero or a positive amount.']);
  });

  test('an email must have one @ with text on both sides', () {
    expect(
      EmployeeDraftValidator.validate(sampleDraft(email: 'ravi@')),
      contains('email'),
    );
    expect(
      EmployeeDraftValidator.validate(sampleDraft(email: 'ravi@site.in')),
      isEmpty,
    );
  });

  test('an unknown wage type is refused', () {
    final errors = EmployeeDraftValidator.validate(
      sampleDraft(wageType: WageType.unknown),
    );

    expect(errors.keys, contains('wageType'));
  });
}
