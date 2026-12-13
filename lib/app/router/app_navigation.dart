import 'package:flutter/widgets.dart';
import 'package:heavens_architecture/app/router/routes.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Top-level shell destinations. The index matches the `StatefulShellBranch`
/// index in `app_router.dart`.
enum PrimaryDestination {
  home('Home', LucideIcons.layoutDashboard, AppRoutes.dashboard),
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

  /// Heading above the nested module list.
  String get modulesHeading => switch (this) {
    PrimaryDestination.projects => 'PROJECT VIEWS',
    PrimaryDestination.home => 'HOME',
    _ => '${label.toUpperCase()} MODULES',
  };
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

/// All WorkLedger modules (plus Dashboard Home). [readers] are the roles that
/// can call at least one GET backing the module, from the `Access` column of
/// the API's `endpoints.md`.
enum AppModule {
  dashboard(
    PrimaryDestination.home,
    'Dashboard',
    AppRoutes.dashboard,
    _anyMember,
  ),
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

/// Shared UI entry used by the unified Web sidebar, top-bar feature switcher,
/// and Dashboard quick launcher.
final class NavFeatureItem {
  const NavFeatureItem({
    required this.label,
    required this.path,
    required this.icon,
    this.description = '',
    this.exact = false,
    this.alsoActiveWhen,
  });

  final String label;
  final String path;
  final IconData icon;
  final String description;
  final bool exact;
  final RegExp? alsoActiveWhen;

  bool isActiveAt(String location) =>
      location == path ||
      (!exact && location.startsWith('$path/')) ||
      (alsoActiveWhen?.hasMatch(location) ?? false);
}

/// A titled group of navigable features visible to the current role.
final class NavSectionGroup {
  const NavSectionGroup({
    required this.heading,
    required this.items,
  });

  final String heading;
  final List<NavFeatureItem> items;
}

/// One entry in a destination's nested module navigation.
final class ModuleNavItem {
  const ModuleNavItem({
    required this.label,
    required this.path,
    required this.icon,
    required this.module,
    this.description = '',
    this.exact = false,
    this.alsoActiveWhen,
  });

  final String label;
  final String path;
  final IconData icon;
  final AppModule module;
  final String description;

  /// Active only on [path] itself, not on paths below it.
  final bool exact;
  final RegExp? alsoActiveWhen;

  bool isActiveAt(String location) =>
      location == path ||
      (!exact && location.startsWith('$path/')) ||
      (alsoActiveWhen?.hasMatch(location) ?? false);

  NavFeatureItem toFeatureItem() => NavFeatureItem(
    label: label,
    path: path,
    icon: icon,
    description: description,
    exact: exact,
    alsoActiveWhen: alsoActiveWhen,
  );
}

final _projectWorkspace = RegExp(r'^/projects/[^/]+/workspace(/|$)');

/// Nested navigation and titles across WorkLedger.
abstract final class AppNavigation {
  static final List<ModuleNavItem> items = [
    const ModuleNavItem(
      label: 'Dashboard',
      path: AppRoutes.dashboard,
      icon: LucideIcons.layoutDashboard,
      module: AppModule.dashboard,
      description: 'Overview & quick actions',
    ),
    const ModuleNavItem(
      label: 'Directory',
      path: AppRoutes.clients,
      icon: LucideIcons.users,
      module: AppModule.clients,
      description: 'Clients & accounts',
    ),
    const ModuleNavItem(
      label: 'Projects',
      path: AppRoutes.projects,
      icon: LucideIcons.folderKanban,
      module: AppModule.projects,
      description: 'Active & planned sites',
      exact: true,
    ),
    ModuleNavItem(
      label: 'Workspace',
      path: AppRoutes.projectsWorkspace,
      icon: LucideIcons.building2,
      module: AppModule.projects,
      description: 'Tabs, bills & ledger',
      alsoActiveWhen: _projectWorkspace,
    ),
    const ModuleNavItem(
      label: 'People & crew',
      path: AppRoutes.people,
      icon: LucideIcons.hardHat,
      module: AppModule.people,
      description: 'Employees & trades',
    ),
    const ModuleNavItem(
      label: 'Attendance',
      path: AppRoutes.attendance,
      icon: LucideIcons.calendarDays,
      module: AppModule.attendance,
      description: 'Daily work logs',
    ),
    const ModuleNavItem(
      label: 'Materials & bills',
      path: AppRoutes.materials,
      icon: LucideIcons.package,
      module: AppModule.materials,
      description: 'Captures & deliveries',
    ),
    const ModuleNavItem(
      label: 'Fleet & vehicles',
      path: AppRoutes.fleet,
      icon: LucideIcons.truck,
      module: AppModule.fleet,
      description: 'Vehicles, trips & fuel',
    ),
    const ModuleNavItem(
      label: 'Equipment & overheads',
      path: AppRoutes.equipment,
      icon: LucideIcons.wrench,
      module: AppModule.equipment,
      description: 'Assets & site costs',
    ),
    const ModuleNavItem(
      label: 'Quotations',
      path: AppRoutes.quotations,
      icon: LucideIcons.fileText,
      module: AppModule.quotations,
      description: 'BOQ & variations',
    ),
    const ModuleNavItem(
      label: 'Bills review',
      path: AppRoutes.bills,
      icon: LucideIcons.receipt,
      module: AppModule.bills,
      description: 'Review & post bills',
    ),
    const ModuleNavItem(
      label: 'Advances',
      path: AppRoutes.advances,
      icon: LucideIcons.banknote,
      module: AppModule.advances,
      description: 'Client & staff advances',
    ),
    const ModuleNavItem(
      label: 'Vendors',
      path: AppRoutes.vendors,
      icon: LucideIcons.store,
      module: AppModule.vendors,
      description: 'Suppliers & balances',
    ),
    const ModuleNavItem(
      label: 'Payroll',
      path: AppRoutes.payroll,
      icon: LucideIcons.users,
      module: AppModule.payroll,
      description: 'Weekly wage runs',
    ),
    const ModuleNavItem(
      label: 'Cashbook',
      path: AppRoutes.cashbook,
      icon: LucideIcons.bookOpen,
      module: AppModule.cashbook,
      description: 'Accounts & daybook',
    ),
    const ModuleNavItem(
      label: 'Reports',
      path: AppRoutes.reports,
      icon: LucideIcons.chartNoAxesCombined,
      module: AppModule.reports,
      description: 'Statements & exports',
    ),
    const ModuleNavItem(
      label: 'Settlement',
      path: AppRoutes.settlement,
      icon: LucideIcons.clipboardCheck,
      module: AppModule.settlement,
      description: 'Final closeout & handoff',
    ),
  ];

  static const List<NavFeatureItem> _adminItems = [
    NavFeatureItem(
      label: 'Business settings',
      path: AppRoutes.businessSettings,
      icon: LucideIcons.settings2,
      description: 'Company profile & rules',
    ),
    NavFeatureItem(
      label: 'Audit log',
      path: AppRoutes.auditLog,
      icon: LucideIcons.history,
      description: 'Recorded system events',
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

  /// Administration entries visible to [role] (Owner & Administrator only).
  static List<NavFeatureItem> adminItemsFor(UserRole? role) =>
      _manageOperations.contains(role ?? UserRole.unknown)
      ? _adminItems
      : const [];

  /// Grouped sections across the whole app for unified Web sidebar, top-bar
  /// feature launcher, and Dashboard quick-access grid.
  static List<NavSectionGroup> allSectionsFor(
    UserRole? role, {
    bool includeHome = true,
    bool includeAdmin = true,
  }) {
    final groups = <NavSectionGroup>[];
    for (final destination in PrimaryDestination.values) {
      if (!includeHome && destination == PrimaryDestination.home) continue;
      final visible = itemsFor(destination, role);
      if (visible.isEmpty) continue;
      groups.add(
        NavSectionGroup(
          heading: destination.modulesHeading,
          items: [for (final item in visible) item.toFeatureItem()],
        ),
      );
    }
    if (includeAdmin) {
      final admin = adminItemsFor(role);
      if (admin.isNotEmpty) {
        groups.add(NavSectionGroup(heading: 'ADMINISTRATION', items: admin));
      }
    }
    return groups;
  }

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
    if (location == AppRoutes.dashboard ||
        location.startsWith('${AppRoutes.dashboard}/')) {
      return 'Dashboard';
    }
    if (location.startsWith('${AppRoutes.clients}/')) return 'Client profile';
    if (location == AppRoutes.projectsWorkspace ||
        location.startsWith('${AppRoutes.projectsWorkspace}/') ||
        _projectWorkspace.hasMatch(location)) {
      return 'Project workspace';
    }
    return AppModule.forPath(location)?.title ?? 'WorkLedger';
  }
}
