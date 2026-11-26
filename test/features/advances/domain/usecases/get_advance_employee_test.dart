import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_parties.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/get_advance_employee.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockEmployeeAdvancesRepository r;
  late GetAdvanceEmployee useCase;

  setUp(() {
    r = MockEmployeeAdvancesRepository();
    useCase = GetAdvanceEmployee(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleEmployee();
    when(
      () => r.getEmployee(employeeId),
    ).thenAnswer((_) async => Right<Failure, AdvanceEmployee>(value));

    expect(await useCase(employeeId), Right<Failure, AdvanceEmployee>(value));
    verify(() => r.getEmployee(employeeId)).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.getEmployee(employeeId),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(employeeId),
      const Left<Failure, AdvanceEmployee>(failure),
    );
  });
}
