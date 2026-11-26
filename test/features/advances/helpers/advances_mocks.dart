import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/features/advances/data/datasources/advances_remote_data_source.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';
import 'package:mocktail/mocktail.dart';

class MockClientAdvancesRepository extends Mock
    implements ClientAdvancesRepository {}

class MockEmployeeAdvancesRepository extends Mock
    implements EmployeeAdvancesRepository {}

class MockCashAccountsRepository extends Mock
    implements CashAccountsRepository {}

class MockAdvancesRemoteDataSource extends Mock
    implements AdvancesRemoteDataSource {}

/// Hands out `key-1`, `key-2`, … so tests can see which key a submit sent.
final class SequenceKeyGenerator implements IdempotencyKeyGenerator {
  var _next = 0;

  @override
  IdempotencyKey generate() => IdempotencyKey('key-${++_next}');
}
