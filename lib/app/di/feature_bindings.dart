import 'package:flutter_riverpod/misc.dart';
import 'package:heavens_architecture/app/di/workspace_action_launcher_impl.dart';
import 'package:heavens_architecture/features/bills/presentation/providers/bills_providers.dart';
import 'package:heavens_architecture/features/cashbook/presentation/providers/cashbook_projects_link.dart';
import 'package:heavens_architecture/features/clients/presentation/providers/projects_module_link.dart';
import 'package:heavens_architecture/features/dashboard/presentation/providers/dashboard_links.dart';
import 'package:heavens_architecture/features/materials/di/materials_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/projects_providers.dart';
import 'package:heavens_architecture/features/projects/presentation/providers/workspace_action_launcher.dart';
import 'package:heavens_architecture/features/reports/presentation/providers/reports_providers.dart';
import 'package:heavens_architecture/features/settlement/presentation/providers/settlement_projects_link.dart';

/// Cross-feature bindings (F15).
///
/// A feature may import another feature's domain only (`architecture.md`).
/// When it needs another feature's repository, it declares a provider of the
/// repository *interface* and this composition root, which already knows
/// every feature through the router, binds it to the owning feature's
/// provider. `bootstrap.dart` applies these to the root `ProviderScope`;
/// tests that pump the whole app apply them too, and feature tests override
/// the consumer's provider with a fake instead.
final List<Override> featureBindings = [
  // Clients: owned projects and "Add project" from a client profile.
  clientsProjectsRepositoryProvider.overrideWith(
    (ref) => ref.watch(projectsRepositoryProvider),
  ),
  // Settlement: the project picker, the project header and reopen.
  settlementProjectsRepositoryProvider.overrideWith(
    (ref) => ref.watch(projectsRepositoryProvider),
  ),
  // Bills review: the materials feature's material bill repository.
  billsMaterialBillRepositoryProvider.overrideWith(
    (ref) => ref.watch(materialBillRepositoryProvider),
  ),
  // Cashbook: optional project attribution on manual cash movements.
  cashbookProjectsRepositoryProvider.overrideWith(
    (ref) => ref.watch(projectsRepositoryProvider),
  ),
  // Dashboard: live KPIs for Owner/Admin and active projects snapshot.
  dashboardReportsRepositoryProvider.overrideWith(
    (ref) => ref.watch(reportsRepositoryProvider),
  ),
  dashboardProjectsRepositoryProvider.overrideWith(
    (ref) => ref.watch(projectsRepositoryProvider),
  ),
  // Projects workspace: open quotation, credit, debit, bill and settlement
  // creation flows directly in place without leaving the workspace.
  workspaceActionLauncherProvider.overrideWithValue(
    const WorkspaceActionLauncherImpl(),
  ),
];
