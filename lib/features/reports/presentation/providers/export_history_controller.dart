import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/reports/domain/entities/export_job.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/unwrap_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'export_history_controller.g.dart';

/// One page of export history (`GET /exports`), newest first. The page
/// number comes from the URL, so each page is its own instance.
@Riverpod(retry: noAutoRetry)
class ExportHistoryController extends _$ExportHistoryController {
  @override
  Future<Paged<ExportJob>> build(int page) async {
    final useCase = ref.watch(listExportsProvider);
    return unwrapOrThrow(await useCase(PageRequest(page: page)));
  }
}
