import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

/// Input for [CreateSettlement].
@immutable
final class CreateSettlementParams {
  const CreateSettlementParams({required this.projectId, required this.draft});

  final String projectId;
  final CreateSettlementDraft draft;

  @override
  bool operator ==(Object other) =>
      other is CreateSettlementParams &&
      other.projectId == projectId &&
      other.draft == draft;

  @override
  int get hashCode => Object.hash(projectId, draft);
}

/// `POST /projects/{projectId}/settlements` (Owner, Admin; not
/// idempotent): saves a draft snapshot and supersedes earlier drafts. A
/// closed project answers `PROJECT_CLOSED`.
final class CreateSettlement
    implements UseCase<Settlement, CreateSettlementParams> {
  const CreateSettlement(this._repository);

  /// `CreateSettlementRequestValidator`: notes at most 2000 characters.
  static const notesMax = 2000;

  final SettlementRepository _repository;

  @override
  FutureEither<Settlement> call(CreateSettlementParams params) async {
    if ((params.draft.notes?.length ?? 0) > notesMax) {
      const message =
          "The length of 'Notes' must be $notesMax characters or fewer.";
      return const Left(
        ValidationFailure(
          message: message,
          fields: {
            'notes': [message],
          },
        ),
      );
    }
    return _repository.create(
      projectId: params.projectId,
      draft: params.draft,
    );
  }
}
