import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/advances/domain/entities/advance_enums.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/cancel_employee_advance.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockEmployeeAdvancesRepository r;
  late CancelEmployeeAdvance useCase;

  setUp(() {
    r = MockEmployeeAdvancesRepository();
    useCase = CancelEmployeeAdvance(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleAdvance(status: AdvanceStatus.cancelled);
    when(
      () => r.cancelEmployeeAdvance(
        employeeId: employeeId,
        advanceId: 'ea-1',
        reason: 'Duplicate',
      ),
    ).thenAnswer((_) async => Right<Failure, EmployeeAdvance>(value));

    expect(
      await useCase(
        const CancelEmployeeAdvanceParams(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        ),
      ),
      Right<Failure, EmployeeAdvance>(value),
    );
    verify(
      () => r.cancelEmployeeAdvance(
        employeeId: employeeId,
        advanceId: 'ea-1',
        reason: 'Duplicate',
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.cancelEmployeeAdvance(
        employeeId: employeeId,
        advanceId: 'ea-1',
        reason: 'Duplicate',
      ),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        const CancelEmployeeAdvanceParams(
          employeeId: employeeId,
          advanceId: 'ea-1',
          reason: 'Duplicate',
        ),
      ),
      const Left<Failure, EmployeeAdvance>(failure),
    );
  });
}
