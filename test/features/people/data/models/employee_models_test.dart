import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/people/data/models/employee_model.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/data/models/wage_type_wire.dart';
import 'package:heavens_architecture/features/people/domain/entities/wage_type.dart';

import '../../fixtures/people_fixtures.dart';

void main() {
  group('EmployeeModel', () {
    test('parses the real payload into an entity', () {
      final employee = EmployeeModel.fromJson(employeeJson()).toEntity();

      expect(employee.id, employeeId);
      expect(employee.fullName, 'Imran Khan');
      expect(employee.role, 'Mason');
      expect(employee.email, isNull);
      expect(employee.joiningDate, DateTime.utc(2018));
      expect(employee.wageType, WageType.daily);
      expect(employee.dailyRate, Decimal.fromInt(900));
      expect(employee.hourlyOtRate, Decimal.fromInt(120));
      expect(employee.shiftOtRate, Decimal.fromInt(400));
      expect(employee.openAdvances, Decimal.zero);
      expect(employee.isActive, isTrue);
      expect(employee.createdAtUtc.isUtc, isTrue);
    });

    test('reads integer and fractional numbers exactly', () {
      final employee = EmployeeModel.fromJson(
        employeeJson(
          wageType: 'Monthly',
          dailyRate: 0,
          monthlySalary: 26000,
          effectiveDailyRate: 1000.0,
        ),
      ).toEntity();

      expect(employee.wageType, WageType.monthly);
      expect(employee.monthlySalary, Decimal.fromInt(26000));
      expect(employee.effectiveDailyRate, Decimal.fromInt(1000));
    });

    test('maps an unknown wage type to unknown instead of failing', () {
      final employee = EmployeeModel.fromJson(
        employeeJson(wageType: 'Hourly'),
      ).toEntity();

      expect(employee.wageType, WageType.unknown);
    });

    test('round-trips through toJson', () {
      final model = EmployeeModel.fromJson(employeeJson());

      expect(EmployeeModel.fromJson(model.toJson()), model);
    });
  });

  group('EmployeeRequestModel', () {
    test('serializes a draft to the EmployeeRequest contract', () {
      final json = EmployeeRequestModel.fromDraft(
        sampleDraft(email: '  '),
      ).toJson();

      expect(json, {
        'fullName': 'Ravi Kumar',
        'role': 'Mason',
        'phone': null,
        'email': null,
        'joiningDate': '2024-04-01',
        'wageType': 'Daily',
        'dailyRate': 950,
        'monthlySalary': 0,
        'hourlyOtRate': 120,
        'shiftOtRate': 0,
        'payeeDetails': null,
        'isActive': true,
        'notes': null,
      });
    });

    test('trims the full name', () {
      final model = EmployeeRequestModel.fromDraft(
        sampleDraft(fullName: '  Ravi Kumar  '),
      );

      expect(model.fullName, 'Ravi Kumar');
    });
  });

  group('wage type wire', () {
    test('writes PascalCase values', () {
      expect(wageTypeToWire(WageType.daily), 'Daily');
      expect(wageTypeToWire(WageType.monthly), 'Monthly');
    });

    test('refuses to send unknown', () {
      expect(() => wageTypeToWire(WageType.unknown), throwsArgumentError);
    });
  });
}
