import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/data/datasources/audit_remote_data_source.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';

final class AuditRepositoryImpl implements AuditRepository {
  const AuditRepositoryImpl(this._remote);

  final AuditRemoteDataSource _remote;

  @override
  FutureEither<Paged<AuditEvent>> getAuditEvents(AuditQuery query) => guard(
    () async => (await _remote.getAuditEvents(query)).map((m) => m.toEntity()),
  );
}
