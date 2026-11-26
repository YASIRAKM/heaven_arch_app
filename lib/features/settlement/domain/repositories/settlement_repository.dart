import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';

/// Project settlements (`/projects/{id}/settlement-preview`,
/// `/projects/{id}/settlements`, `/settlements/{id}`). Owner and
/// Administrator only (`ManageOperations`).
abstract interface class SettlementRepository {
  FutureEither<Settlement> getPreview(String projectId);

  FutureEither<List<Settlement>> listForProject(String projectId);

  /// Saves a draft snapshot; earlier drafts become Superseded. Not
  /// idempotent on the server; never retried automatically.
  FutureEither<Settlement> create({
    required String projectId,
    required CreateSettlementDraft draft,
  });

  FutureEither<Settlement> get(String settlementId);

  /// Idempotent: [key] is sent as `Idempotency-Key`. Locks the snapshot,
  /// issues the certificate and closes the project.
  FutureEither<Settlement> finalize({
    required String settlementId,
    required IdempotencyKey key,
  });
}
