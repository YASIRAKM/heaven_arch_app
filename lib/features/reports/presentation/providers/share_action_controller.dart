import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/report_mutation.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/share_links_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'share_action_controller.g.dart';

/// Creates a share link (`POST /shares`). Owner and Administrator only.
@riverpod
class ShareActionController extends _$ShareActionController {
  @override
  ReportMutation<ShareLink> build() => const ReportMutationIdle<ShareLink>();

  void reset() => state = const ReportMutationIdle<ShareLink>();

  Future<void> create(ShareRequest request) async {
    if (state.isRunning) return;
    state = const ReportMutationRunning<ShareLink>();
    final createShare = ref.read(createShareProvider);
    final result = await createShare(request);
    if (!ref.mounted) return;
    state = result.fold(ReportMutationFailed<ShareLink>.new, (link) {
      ref.invalidate(shareLinksControllerProvider);
      return ReportMutationDone<ShareLink>(link);
    });
  }
}

/// Revokes a share link (`DELETE /shares/{id}`). The state's value is the
/// revoked link's id.
@riverpod
class RevokeShareController extends _$RevokeShareController {
  @override
  ReportMutation<String> build() => const ReportMutationIdle<String>();

  void reset() => state = const ReportMutationIdle<String>();

  Future<void> revoke(String shareId) async {
    if (state.isRunning) return;
    state = const ReportMutationRunning<String>();
    final revokeShare = ref.read(revokeShareProvider);
    final result = await revokeShare(shareId);
    if (!ref.mounted) return;
    state = result.fold(ReportMutationFailed<String>.new, (_) {
      ref.invalidate(shareLinksControllerProvider);
      return ReportMutationDone<String>(shareId);
    });
  }
}
