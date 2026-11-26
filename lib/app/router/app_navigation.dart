import 'package:flutter/widgets.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The four top-level destinations, in the prototype's order
/// (`src/app/navigation.ts` `primaryNavigation`). The index is the
/// `StatefulShellBranch` index.
enum PrimaryDestination {
  clients('Clients', LucideIcons.users, AppRoutes.clients),
  projects('Projects', LucideIcons.folderKanban, AppRoutes.projects),
  operations('Operations', LucideIcons.building2, AppRoutes.people),
  money('Money', LucideIcons.walletCards, AppRoutes.bills)
  ;

  const PrimaryDestination(this.label, this.icon, this.path);

  final String label;
  final IconData icon;

  /// Where the destination opens first.
  final String path;

  /// Heading above the nested module list, as the prototype's sidebar.
  String get modulesHeading => this == PrimaryDestination.projects
      ? 'PROJECT VIEWS'
      : '${label.toUpperCase()} MODULES';
}

const Set<UserRole> _anyMember = {
  UserRole.owner,
  UserRole.administrator,
  UserRole.siteSupervisor,
  UserRole.viewer,
  UserRole.unknown,
};
const Set<UserRole> _siteWork = {
  UserRole.owner,
  UserRole.administrator,
  UserRole.siteSupervisor,
};
const Set<UserRole> _manageOperations = {
  UserRole.owner,
  UserRole.administrator,
};

/// The 15 WorkLedger modules. [readers] are the roles that can call at least
/// one GET backing the module, from the `Access` column of the API's
/// `endpoints.md` (table in `docs/features/foundation/f11-shell.md`).
enum AppModule {
  clients(PrimaryDestination.clients, 'Clients', AppRoutes.clients, _anyMember),
  projects(
    PrimaryDestination.projects,
    'Projects',
    AppRoutes.projects,
    _anyMember,
  ),
  people(
    PrimaryDestination.operations,
    'People & crew',
    AppRoutes.people,
    _siteWork,
  ),
  attendance(
    PrimaryDestination.operations,
    'Attendance',
    AppRoutes.attendance,
    _siteWork,
  ),
  materials(
    PrimaryDestination.operations,
    'Materials & bills',
    AppRoutes.materials,
    _anyMember,
  ),
  fleet(
    PrimaryDestination.operations,
    'Fleet & vehicles',
    AppRoutes.fleet,
    _manageOperations,
  ),
  equipment(
    PrimaryDestination.operations,
    'Equipment & overheads',
    AppRoutes.equipment,
    _anyMember,
  ),
  quotations(
    PrimaryDestination.money,
    'Quotations & variations',
    AppRoutes.quotations,
    _anyMember,
  ),
  bills(PrimaryDestination.money, 'Bills review', AppRoutes.bills, _anyMember),
  advances(
    PrimaryDestination.money,
    'Advances',
    AppRoutes.advances,
    _anyMember,
  ),
  vendors(
    PrimaryDestination.money,
    'Vendors & statements',
    AppRoutes.vendors,
    _anyMember,
  ),
  payroll(
    PrimaryDestination.money,
    'Weekly payroll',
    AppRoutes.payroll,
    _manageOperations,
  ),
  cashbook(
    PrimaryDestination.money,
    'Cashbook & daybook',
    AppRoutes.cashbook,
    _manageOperations,
  ),
  reports(
    PrimaryDestination.money,
    'Reports & exports',
    AppRoutes.reports,
    _anyMember,
  ),
  settlement(
    PrimaryDestination.money,
    'Final settlement & closeout',
    AppRoutes.settlement,
    _manageOperations,
  )
  ;

  const AppModule(this.destination, this.title, this.basePath, this.readers);

  final PrimaryDestination destination;

  /// Page title, as the prototype's `getModuleTitle`.
  final String title;
  final String basePath;
  final Set<UserRole> readers;

  /// `null` means no session is known. It fails closed and is treated like
  /// [UserRole.unknown], so only modules every member can read are shown and
  /// an anonymous visitor never sees Owner/Administrator modules. This is a
  /// usability aid only; the API enforces access.
  bool isVisibleTo(UserRole? role) =>
      readers.contains(role ?? UserRole.unknown);

  /// The module owning [path], or `null` when no module does.
  static AppModule? forPath(String path) {
    for (final module in values) {
      if (path == module.basePath || path.startsWith('${module.basePath}/')) {
        return module;
      }
    }
    return null;
  }
}

/// One entry in a destination's nested module navigation.
final class ModuleNavItem {
  const ModuleNavItem({
    required this.label,
    required this.path,
    required this.icon,
    required this.module,
    this.exact = false,
    this.alsoActiveWhen,
  });

  final String label;
  final String path;
  final IconData icon;
  final AppModule module;

  /// Active only on [path] itself, not on paths below it.
  final bool exact;
  final RegExp? alsoActiveWhen;

  bool isActiveAt(String location) =>
      location == path ||
      (!exact && location.startsWith('$path/')) ||
      (alsoActiveWhen?.hasMatch(location) ?? false);
}

final _projectWorkspace = RegExp(r'^/projects/[^/]+/workspace(/|$)');

/// Nested navigation and titles, ported from `src/app/navigation.ts`.
abstract final class AppNavigation {
  static final List<ModuleNavItem> items = [
    const ModuleNavItem(
      label: 'Directory',
      path: AppRoutes.clients,
      icon: LucideIcons.users,
      module: AppModule.clients,
    ),
    const ModuleNavItem(
      label: 'Projects',
      path: AppRoutes.projects,
      icon: LucideIcons.folderKanban,
      module: AppModule.projects,
      exact: true,
    ),
    ModuleNavItem(
      label: 'Workspace',
      path: AppRoutes.projectsWorkspace,
      icon: LucideIcons.building2,
      module: AppModule.projects,
      alsoActiveWhen: _projectWorkspace,
    ),
    const ModuleNavItem(
      label: 'People & crew',
      path: AppRoutes.people,
      icon: LucideIcons.hardHat,
      module: AppModule.people,
    ),
    const ModuleNavItem(
      label: 'Attendance',
      path: AppRoutes.attendance,
      icon: LucideIcons.calendarDays,
      module: AppModule.attendance,
    ),
    const ModuleNavItem(
      label: 'Materials & bills',
      path: AppRoutes.materials,
      icon: LucideIcons.package,
      module: AppModule.materials,
    ),
    const ModuleNavItem(
      label: 'Fleet & vehicles',
      path: AppRoutes.fleet,
      icon: LucideIcons.truck,
      module: AppModule.fleet,
    ),
    const ModuleNavItem(
      label: 'Equipment & overheads',
      path: AppRoutes.equipment,
      icon: LucideIcons.wrench,
      module: AppModule.equipment,
    ),
    const ModuleNavItem(
      label: 'Quotations',
      path: AppRoutes.quotations,
      icon: LucideIcons.fileText,
      module: AppModule.quotations,
    ),
    const ModuleNavItem(
      label: 'Bills review',
      path: AppRoutes.bills,
      icon: LucideIcons.receipt,
      module: AppModule.bills,
    ),
    const ModuleNavItem(
      label: 'Advances',
      path: AppRoutes.advances,
      icon: LucideIcons.banknote,
      module: AppModule.advances,
    ),
    const ModuleNavItem(
      label: 'Vendors',
      path: AppRoutes.vendors,
      icon: LucideIcons.store,
      module: AppModule.vendors,
    ),
    const ModuleNavItem(
      label: 'Payroll',
      path: AppRoutes.payroll,
      icon: LucideIcons.users,
      module: AppModule.payroll,
    ),
    const ModuleNavItem(
      label: 'Cashbook',
      path: AppRoutes.cashbook,
      icon: LucideIcons.bookOpen,
      module: AppModule.cashbook,
    ),
    const ModuleNavItem(
      label: 'Reports',
      path: AppRoutes.reports,
      icon: LucideIcons.chartNoAxesCombined,
      module: AppModule.reports,
    ),
    const ModuleNavItem(
      label: 'Settlement',
      path: AppRoutes.settlement,
      icon: LucideIcons.clipboardCheck,
      module: AppModule.settlement,
    ),
  ];

  /// The nested items of [destination] that [role] may see.
  static List<ModuleNavItem> itemsFor(
    PrimaryDestination destination,
    UserRole? role,
  ) => [
    for (final item in items)
      if (item.module.destination == destination &&
          item.module.isVisibleTo(role))
        item,
  ];

  /// Where [destination] opens for [role]: its first visible module.
  static String defaultLocation(
    PrimaryDestination destination,
    UserRole? role,
  ) {
    final visible = itemsFor(destination, role);
    return visible.isEmpty ? destination.path : visible.first.path;
  }

  /// The top bar title for [location], as the prototype's `getModuleTitle`.
  static String titleFor(String location) {
    if (location.startsWith('${AppRoutes.clients}/')) return 'Client profile';
    if (location == AppRoutes.projectsWorkspace ||
        location.startsWith('${AppRoutes.projectsWorkspace}/') ||
        _projectWorkspace.hasMatch(location)) {
      return 'Project workspace';
    }
    return AppModule.forPath(location)?.title ?? 'WorkLedger';
  }
}
