import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/features/advances/domain/entities/employee_advance.dart';
import 'package:heavens_architecture/features/advances/domain/usecases/pay_employee_advance.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/advances_fixtures.dart';
import '../../helpers/advances_mocks.dart';

void main() {
  late MockEmployeeAdvancesRepository r;
  late PayEmployeeAdvance useCase;

  setUp(() {
    r = MockEmployeeAdvancesRepository();
    useCase = PayEmployeeAdvance(r);
  });

  test('returns the repository result unchanged', () async {
    final value = sampleAdvance();
    when(
      () => r.payEmployeeAdvance(
        employeeId: employeeId,
        draft: sampleAdvanceDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).thenAnswer((_) async => Right<Failure, EmployeeAdvance>(value));

    expect(
      await useCase(
        PayEmployeeAdvanceParams(
          employeeId: employeeId,
          draft: sampleAdvanceDraft(),
          key: IdempotencyKey('k1'),
        ),
      ),
      Right<Failure, EmployeeAdvance>(value),
    );
    verify(
      () => r.payEmployeeAdvance(
        employeeId: employeeId,
        draft: sampleAdvanceDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).called(1);
  });

  test('returns the repository failure unchanged', () async {
    const failure = Failure.invalidState(message: 'Not allowed.');
    when(
      () => r.payEmployeeAdvance(
        employeeId: employeeId,
        draft: sampleAdvanceDraft(),
        key: IdempotencyKey('k1'),
      ),
    ).thenAnswer((_) async => const Left(failure));

    expect(
      await useCase(
        PayEmployeeAdvanceParams(
          employeeId: employeeId,
          draft: sampleAdvanceDraft(),
          key: IdempotencyKey('k1'),
        ),
      ),
      const Left<Failure, EmployeeAdvance>(failure),
    );
  });
}
