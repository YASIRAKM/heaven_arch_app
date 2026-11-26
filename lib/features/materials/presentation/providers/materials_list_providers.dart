import 'package:heavens_architecture/core/providers/retry_policy.dart';
import 'package:heavens_architecture/core/session/current_user_role.dart';
import 'package:heavens_architecture/core/sync/data_revision.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/usecase/usecase.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_query.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/presentation/materials_permissions.dart';
import 'package:heavens_architecture/features/materials/presentation/models/materials_metrics.dart';
import 'package:heavens_architecture/features/materials/presentation/providers/materials_list_query_controller.dart';
import 'package:heavens_architecture/shared/state/mutation_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'materials_list_providers.g.dart';

/// List scope keys for [MaterialsListQueryController].
abstract final class MaterialsScopes {
  static String bills(MaterialBillStatus? status) =>
      'bills:${status?.name ?? 'all'}';

  static String captures(CaptureState? state) =>
      'captures:${state?.name ?? 'all'}';
}

/// Today's date, injectable so month boundaries are testable.
@riverpod
DateTime Function() materialsClock(Ref ref) => DateTime.now;

/// One page of bills for the status in the URL, with the search and page
/// from [MaterialsListQueryController].
@Riverpod(retry: noAutoRetry)
Future<Paged<MaterialBill>> materialsBillsPage(
  Ref ref,
  MaterialBillStatus? status,
) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  final query = ref.watch(
    materialsListQueryControllerProvider(MaterialsScopes.bills(status)),
  );
  final result = await ref
      .watch(getMaterialBillsProvider)
      .call(
        MaterialBillQuery(
          page: query.page,
          status: status,
          search: query.isSearching ? query.search : null,
        ),
      );
  return resultToFuture(result);
}

/// One page of captures for the state in the URL. The API has no capture
/// search, so only the page comes from the query controller.
@Riverpod(retry: noAutoRetry)
Future<Paged<Capture>> materialsCapturesPage(
  Ref ref,
  CaptureState? state,
) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  final query = ref.watch(
    materialsListQueryControllerProvider(MaterialsScopes.captures(state)),
  );
  final result = await ref
      .watch(getCapturesProvider)
      .call(CaptureQuery(page: query.page, state: state));
  return resultToFuture(result);
}

@Riverpod(retry: noAutoRetry)
Future<MaterialsMetrics> materialsMetrics(Ref ref) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  final canReadCaptures = MaterialsPermissions(
    ref.watch(currentUserRoleProvider),
  ).canReadCaptures;
  final getBills = ref.watch(getMaterialBillsProvider);
  final now = ref.watch(materialsClockProvider)();
  final firstDay = DateTime.utc(now.year, now.month);
  final lastDay = DateTime.utc(now.year, now.month + 1, 0);

  final month = getBills(
    MaterialBillQuery(pageSize: 1, from: firstDay, to: lastDay),
  );
  final drafts = getBills(
    const MaterialBillQuery(pageSize: 1, status: MaterialBillStatus.draft),
  );
  final captures = canReadCaptures
      ? ref
            .watch(getCapturesProvider)
            .call(
              const CaptureQuery(pageSize: 1, state: CaptureState.needsReview),
            )
      : null;

  final monthPage = await resultToFuture(await month);
  final draftPage = await resultToFuture(await drafts);
  final capturePage = captures == null
      ? null
      : await resultToFuture(await captures);
  return MaterialsMetrics(
    billsThisMonth: monthPage.totalCount,
    drafts: draftPage.totalCount,
    capturesToReview: capturePage?.totalCount,
  );
}

@Riverpod(retry: noAutoRetry)
Future<List<VendorOption>> materialVendorOptions(Ref ref) async {
  final result = await ref
      .watch(getVendorOptionsProvider)
      .call(
        const NoParams(),
      );
  final vendors = await resultToFuture(result);
  return [
    for (final v in vendors)
      if (!v.isArchived) v,
  ];
}

@Riverpod(retry: noAutoRetry)
Future<List<ProjectOption>> materialProjectOptions(Ref ref) async =>
    resultToFuture(
      await ref.watch(getProjectOptionsProvider).call(const NoParams()),
    );

/// A bill loaded for editing (handoff from Bills review).
@Riverpod(retry: noAutoRetry)
Future<MaterialBill> materialBillForEdit(Ref ref, String billId) async {
  ref.watch(dataRevisionProvider(DataTopic.materialBills));
  return resultToFuture(await ref.watch(getMaterialBillProvider).call(billId));
}
