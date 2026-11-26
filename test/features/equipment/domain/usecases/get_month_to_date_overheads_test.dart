import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/equipment/domain/entities/overhead_period_total.dart';
import 'package:heavens_architecture/features/equipment/domain/usecases/get_month_to_date_overheads.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/equipment_fixtures.dart';
import '../../helpers/equipment_mocks.dart';

void main() {
  late MockEquipmentRepository repository;

  setUp(() => repository = MockEquipmentRepository());

  test('returns the server total unchanged', () async {
    when(repository.getMonthToDateOverheads).thenAnswer(
      (_) async => Right<Failure, OverheadPeriodTotal>(overheadTotal),
    );

    final result = await GetMonthToDateOverheads(
      repository,
    ).call(const NoParams());

    expect(result.getRight().toNullable(), overheadTotal);
  });

  test('returns a forbidden failure unchanged', () async {
    const failure = Failure.forbidden(message: 'Owner or Administrator only');
    when(repository.getMonthToDateOverheads).thenAnswer(
      (_) async => const Left<Failure, OverheadPeriodTotal>(failure),
    );

    final result = await GetMonthToDateOverheads(
      repository,
    ).call(const NoParams());

    expect(result.getLeft().toNullable(), failure);
  });
}
