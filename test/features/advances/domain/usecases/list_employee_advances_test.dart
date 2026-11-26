import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/list_employee_advances.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockEmployeeAdvancesRepository r;
  late ListEmployeeAdvances useCase;

  setUp(() {
    r = MockEmployeeAdvancesRepository();
    useCase = ListEmployeeAdvances(r);
  });

  test('returns the repository result unchanged', () async {
    final value = [sampleAdvance()];
    when(
      () => r.listEmployeeAdvances(employeeId),
    ).thenAnswer((_) async => Right<Failure, List<EmployeeAdvance>>(value));

    expect(
      await useCase(employeeId),
      Right<Failure, List<EmployeeAdvance>>(value),
    );
    verify(() => r.listEmployeeAdvances(employeeId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.listEmployeeAdvances(employeeId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(employeeId),
      const Left<Failure, List<EmployeeAdvance>>(failure),
    );
  });
}
