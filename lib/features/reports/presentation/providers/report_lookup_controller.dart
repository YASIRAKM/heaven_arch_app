import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/unwrap_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'report_lookup_controller.g.dart';

/// The choices for one report filter picker.
@Riverpod(retry: noAutoRetry)
class ReportLookupController extends _$ReportLookupController {
  @override
  Future<ReportLookupResult> build(ReportLookupQuery query) async {
    final useCase = ref.watch(getReportLookupOptionsProvider);
    return unwrapOrThrow(await useCase(query));
  }
}
