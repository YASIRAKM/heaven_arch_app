import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';

/// Lists audit events with filters (`GET /audit`).
final class GetAuditEvents implements UseCase<Paged<AuditEvent>, AuditQuery> {
  const GetAuditEvents(this._repository);

  final AuditRepository _repository;

  @override
  FutureEither<Paged<AuditEvent>> call(AuditQuery params) =>
      _repository.getAuditEvents(params);
}
