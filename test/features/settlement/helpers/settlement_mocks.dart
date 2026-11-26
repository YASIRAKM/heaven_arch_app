import 'package:heavens_architecture/core/files/file_downloader.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/features/projects/domain/repositories/projects_repository.dart';
import 'package:heavens_architecture/features/settlement/data/datasources/settlement_remote_data_source.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_certificate_repository.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockSettlementRepository extends Mock implements SettlementRepository {}

class MockSettlementCertificateRepository extends Mock
    implements SettlementCertificateRepository {}

/// The shared F14 downloader, behind the certificate repository.
class MockFileDownloader extends Mock implements FileDownloader {}

class MockSettlementRemoteDataSource extends Mock
    implements SettlementRemoteDataSource {}

/// The projects domain repository, behind the projects use cases this
/// feature reuses.
class MockProjectsRepository extends Mock implements ProjectsRepository {}

/// Hands out `key-1`, `key-2`, … so tests can see which key a submit sent.
final class SequenceKeyGenerator implements IdempotencyKeyGenerator {
  var _next = 0;

  @override
  IdempotencyKey generate() => IdempotencyKey('key-${++_next}');
}
