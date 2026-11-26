import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/reports/domain/entities/share_link.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/unwrap_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'share_links_controller.g.dart';

/// The business's share links (`GET /shares`). Owner and Administrator only.
@Riverpod(retry: noAutoRetry)
class ShareLinksController extends _$ShareLinksController {
  @override
  Future<List<ShareLink>> build() async {
    final useCase = ref.watch(listSharesProvider);
    return unwrapOrThrow(await useCase(const NoParams()));
  }
}
