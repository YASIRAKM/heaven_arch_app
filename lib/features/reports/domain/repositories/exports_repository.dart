import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_request.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';

/// Export files (`/exports`) and their share links (`/shares`).
abstract interface class ExportsRepository {
  /// Generates the file inline. Idempotent with [idempotencyKey].
  FutureEither<ExportJob> createExport(
    ExportRequest request, {
    required IdempotencyKey idempotencyKey,
  });

  /// Newest first. Members other than Owner and Administrator see their own.
  FutureEither<Paged<ExportJob>> listExports(PageRequest page);

  /// The job with a fresh signed download link while it is completed.
  FutureEither<ExportJob> getExport(String exportId);

  /// Owner and Administrator only. Not paged (the server returns up to 200).
  FutureEither<List<ShareLink>> listShares();

  /// Owner and Administrator only.
  FutureEither<ShareLink> createShare(ShareRequest request);

  /// Owner and Administrator only. Revoking twice is not an error.
  FutureEither<void> revokeShare(String shareId);
}
