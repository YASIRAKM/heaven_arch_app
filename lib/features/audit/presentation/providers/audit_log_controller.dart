import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/features/audit/presentation/providers/audit_providers.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audit_log_controller.g.dart';

/// One page of the audit log for the filters in the URL (`GET /audit`).
///
/// The filters are the family argument because the URL owns them; a filter
/// change is a navigation, which builds a new page of results.
@Riverpod(retry: noAutoRetry)
class AuditLogController extends _$AuditLogController {
  @override
  Future<Paged<AuditEvent>> build(AuditFilter filter) async {
    final result = await ref
        .watch(getAuditEventsProvider)
        .call(filter.toAuditQuery());
    return resultToFuture(result);
  }
}
