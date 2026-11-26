import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_query.dart';
import 'package:heavens_architecture/features/audit/domain/entities/record_history_query.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';

/// The audit history of one record (`GET /audit?entityType=&entityId=`).
///
/// Reusable by other features through this domain class: they ask for one
/// record's history without knowing the audit filters. Both keys are
/// required, because without them the server would return the whole
/// business's trail.
final class GetRecordHistory
    implements UseCase<Paged<AuditEvent>, RecordHistoryQuery> {
  const GetRecordHistory(this._repository);

  final AuditRepository _repository;

  @override
  FutureEither<Paged<AuditEvent>> call(RecordHistoryQuery params) async {
    final entityType = params.entityType.trim();
    final entityId = params.entityId.trim();
    if (entityType.isEmpty || entityId.isEmpty) {
      return Left(
        Failure.validation(
          message: 'Choose a record to see its history.',
          fields: {
            if (entityType.isEmpty) 'entityType': ['Entity type is required.'],
            if (entityId.isEmpty) 'entityId': ['Entity id is required.'],
          },
        ),
      );
    }
    return _repository.getAuditEvents(
      AuditQuery(page: params.page, entityType: entityType, entityId: entityId),
    );
  }
}
