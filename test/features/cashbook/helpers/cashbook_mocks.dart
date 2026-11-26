import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/features/cashbook/data/datasources/cashbook_remote_data_source.dart';
import 'package:heavens_architecture/features/cashbook/domain/repositories/cashbook_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockCashAccountsRepository extends Mock
    implements CashAccountsRepository {}

class MockCashbookRepository extends Mock implements CashbookRepository {}

class MockCashbookRemoteDataSource extends Mock
    implements CashbookRemoteDataSource {}

/// Hands out `key-1`, `key-2`, … so tests can see which key a submit sent.
final class SequenceKeyGenerator implements IdempotencyKeyGenerator {
  var _next = 0;

  @override
  IdempotencyKey generate() => IdempotencyKey('key-${++_next}');
}
