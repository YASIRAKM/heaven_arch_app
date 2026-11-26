import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/data/datasources/exports_remote_data_source.dart';
import 'package:heavens_architecture/features/reports/data/models/export_request_model.dart';
import 'package:heavens_architecture/features/reports/data/models/share_link_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/domain/repositories/exports_repository.dart';

final class ExportsRepositoryImpl implements ExportsRepository {
  const ExportsRepositoryImpl(this._remote);

  final ExportsRemoteDataSource _remote;

  @override
  FutureEither<ExportJob> createExport(
    ExportRequest request, {
    required IdempotencyKey idempotencyKey,
  }) => guard(
    () async => (await _remote.createExport(
      ExportRequestModel.fromEntity(request),
      idempotencyKey: idempotencyKey,
    )).toEntity(),
  );

  @override
  FutureEither<Paged<ExportJob>> listExports(PageRequest page) => guard(
    () async => (await _remote.listExports(page)).map((m) => m.toEntity()),
  );

  @override
  FutureEither<ExportJob> getExport(String exportId) =>
      guard(() async => (await _remote.getExport(exportId)).toEntity());

  @override
  FutureEither<List<ShareLink>> listShares() => guard(
    () async => [for (final m in await _remote.listShares()) m.toEntity()],
  );

  @override
  FutureEither<ShareLink> createShare(ShareRequest request) => guard(
    () async => (await _remote.createShare(
      ShareRequestModel.fromEntity(request),
    )).toEntity(),
  );

  @override
  FutureEither<void> revokeShare(String shareId) =>
      guard(() => _remote.revokeShare(shareId));
}
