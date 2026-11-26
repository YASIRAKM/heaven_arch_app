import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/settlement/data/datasources/settlement_remote_data_source.dart';
import 'package:heavens_architecture/features/settlement/data/models/settlement_model.dart';
import 'package:heavens_architecture/features/settlement/domain/entities/settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';

final class SettlementRepositoryImpl implements SettlementRepository {
  const SettlementRepositoryImpl(this._remote);

  final SettlementRemoteDataSource _remote;

  @override
  FutureEither<Settlement> getPreview(String projectId) =>
      guard(() async => (await _remote.getPreview(projectId)).toEntity());

  @override
  FutureEither<List<Settlement>> listForProject(String projectId) => guard(
    () async => [
      for (final m in await _remote.listForProject(projectId)) m.toEntity(),
    ],
  );

  @override
  FutureEither<Settlement> create({
    required String projectId,
    required CreateSettlementDraft draft,
  }) => guard(
    () async => (await _remote.create(
      projectId,
      CreateSettlementRequestModel(draft),
    )).toEntity(),
  );

  @override
  FutureEither<Settlement> get(String settlementId) =>
      guard(() async => (await _remote.get(settlementId)).toEntity());

  @override
  FutureEither<Settlement> finalize({
    required String settlementId,
    required IdempotencyKey key,
  }) => guard(
    () async => (await _remote.finalize(settlementId, key)).toEntity(),
  );
}
