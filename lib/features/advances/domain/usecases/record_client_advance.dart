import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/advances/domain/entities/client_advance.dart';
import 'package:heavens_architecture/features/advances/domain/repositories/advances_repositories.dart';

/// Input for [RecordClientAdvance]. [key] is created once per intent.
@immutable
final class RecordClientAdvanceParams {
  const RecordClientAdvanceParams({
    required this.projectId,
    required this.draft,
    required this.key,
  });

  final String projectId;
  final ClientAdvanceDraft draft;
  final IdempotencyKey key;

  @override
  bool operator ==(Object other) =>
      other is RecordClientAdvanceParams &&
      other.projectId == projectId &&
      other.draft == draft &&
      other.key == key;

  @override
  int get hashCode => Object.hash(projectId, draft, key);
}

/// `POST /projects/{projectId}/advances` (Owner, Admin; idempotent).
/// Credits the project ledger and adds a cashbook inflow. A closed project
/// answers `PROJECT_CLOSED`.
final class RecordClientAdvance
    implements UseCase<ClientAdvance, RecordClientAdvanceParams> {
  const RecordClientAdvance(this._repository);

  final ClientAdvancesRepository _repository;

  @override
  FutureEither<ClientAdvance> call(RecordClientAdvanceParams params) =>
      _repository.recordClientAdvance(
        projectId: params.projectId,
        draft: params.draft,
        key: params.key,
      );
}
