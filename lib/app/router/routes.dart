/// Route paths, child segments, names and path parameters. Never hard-code a
/// path string outside this file.
///
/// Paths mirror the React prototype (`src/app/App.tsx`). Detail paths the
/// prototype lacks are named after the API's detail GET id
/// (`docs/features/foundation/f11-shell.md`). Each `*Segment` is the child
/// path a feature's routes file nests under its list route.
abstract final class AppRoutes {
  static const root = '/';

  /// Where `/` and every signed-in start land.
  static const String home = dashboard;

  // Dashboard
  static const dashboard = '/dashboard';
  static const dashboardName = 'dashboard';

  // Auth: outside the four destinations, with no token or email in the URL.
  static const signIn = '/sign-in';
  static const signInName = 'sign-in';
  static const register = '/register';
  static const registerName = 'register';
  static const forgotPassword = '/forgot-password';
  static const forgotPasswordName = 'forgot-password';
  static const resetPassword = '/reset-password';
  static const resetPasswordName = 'reset-password';

  /// Shown while a saved session is restored.
  static const session = '/session';
  static const sessionName = 'session';
  static const accountPassword = '/account/password';
  static const accountPasswordName = 'account-password';
  static const accountBusiness = '/account/business';
  static const accountBusinessName = 'account-business';

  // Account-level areas the prototype has no module for (API features
  // `BusinessSettings`, `Audit`, `Files`). Top level, outside the four
  // destinations, reached from the account menu or from an attachment row.
  static const businessSettings = '/account/settings';
  static const businessSettingsName = 'business-settings';
  static const auditLog = '/account/audit';
  static const auditLogName = 'audit-log';
  static const fileViewer = '/files/:${RouteParams.fileId}';
  static const fileViewerName = 'file-viewer';

  // Clients
  static const clients = '/clients';
  static const clientsName = 'clients';
  static const clientProfile = '$clients/$clientProfileSegment';
  static const clientProfileSegment = ':${RouteParams.clientId}';
  static const clientProfileName = 'client-profile';

  // Projects
  static const projects = '/projects';
  static const projectsName = 'projects';
  static const projectsWorkspace = '$projects/$projectsWorkspaceSegment';
  static const projectsWorkspaceSegment = 'workspace';
  static const projectsWorkspaceName = 'projects-workspace';
  static const projectsWorkspaceTab = '$projectsWorkspace/$workspaceTabSegment';
  static const projectsWorkspaceTabName = 'projects-workspace-tab';
  static const projectWorkspace = '$projects/$projectWorkspaceSegment';
  static const projectWorkspaceSegment = ':${RouteParams.projectId}/workspace';
  static const projectWorkspaceName = 'project-workspace';
  static const projectWorkspaceTab = '$projectWorkspace/$workspaceTabSegment';
  static const projectWorkspaceTabName = 'project-workspace-tab';
  static const workspaceTabSegment = ':${RouteParams.tab}';

  // Operations
  static const operations = '/operations';

  static const people = '$operations/people';
  static const peopleName = 'people';
  static const employeeDetail = '$people/$employeeDetailSegment';
  static const employeeDetailSegment = ':${RouteParams.employeeId}';
  static const employeeDetailName = 'employee-detail';

  static const attendance = '$operations/attendance';
  static const attendanceName = 'attendance';
  static const attendanceDetail = '$attendance/$attendanceDetailSegment';
  static const attendanceDetailSegment = ':${RouteParams.attendanceId}';
  static const attendanceDetailName = 'attendance-detail';

  static const materials = '$operations/materials';
  static const materialsName = 'materials';
  static const captureDetail = '$materials/$captureDetailSegment';
  static const captureDetailSegment = ':${RouteParams.captureId}';
  static const captureDetailName = 'capture-detail';

  static const fleet = '$operations/fleet';
  static const fleetName = 'fleet';
  static const vehicleDetail = '$fleet/$vehicleDetailSegment';
  static const vehicleDetailSegment = ':${RouteParams.vehicleId}';
  static const vehicleDetailName = 'vehicle-detail';

  static const equipment = '$operations/equipment';
  static const equipmentName = 'equipment';
  static const expenseDetail = '$equipment/$expenseDetailSegment';
  static const expenseDetailSegment = ':${RouteParams.expenseId}';
  static const expenseDetailName = 'expense-detail';

  // Money
  static const money = '/money';

  static const quotations = '$money/quotations';
  static const quotationsName = 'quotations';
  static const quotationDetail = '$quotations/$quotationDetailSegment';
  static const quotationDetailSegment = ':${RouteParams.quotationId}';
  static const quotationDetailName = 'quotation-detail';

  static const bills = '$money/bills';
  static const billsName = 'bills';
  static const billDetail = '$bills/$billDetailSegment';
  static const billDetailSegment = ':${RouteParams.billId}';
  static const billDetailName = 'bill-detail';

  static const advances = '$money/advances';
  static const advancesName = 'advances';

  static const vendors = '$money/vendors';
  static const vendorsName = 'vendors';
  static const vendorDetail = '$vendors/$vendorDetailSegment';
  static const vendorDetailSegment = ':${RouteParams.vendorId}';
  static const vendorDetailName = 'vendor-detail';

  static const payroll = '$money/payroll';
  static const payrollName = 'payroll';
  static const payrollRunDetail = '$payroll/$payrollRunDetailSegment';
  static const payrollRunDetailSegment = ':${RouteParams.runId}';
  static const payrollRunDetailName = 'payroll-run-detail';

  static const cashbook = '$money/cashbook';
  static const cashbookName = 'cashbook';

  static const reports = '$money/reports';
  static const reportsName = 'reports';

  static const settlement = '$money/settlement';
  static const settlementName = 'settlement';
  static const settlementDetail = '$settlement/$settlementDetailSegment';
  static const settlementDetailSegment = ':${RouteParams.settlementId}';
  static const settlementDetailName = 'settlement-detail';
}

/// Path parameter names used in [AppRoutes].
abstract final class RouteParams {
  static const clientId = 'clientId';
  static const projectId = 'projectId';
  static const tab = 'tab';
  static const employeeId = 'employeeId';
  static const attendanceId = 'attendanceId';
  static const captureId = 'captureId';
  static const vehicleId = 'vehicleId';
  static const expenseId = 'expenseId';
  static const quotationId = 'quotationId';
  static const billId = 'billId';
  static const vendorId = 'vendorId';
  static const runId = 'runId';
  static const settlementId = 'settlementId';
  static const fileId = 'fileId';
}

/// Query parameter names. A cross-module handoff carries the way back in the
/// URL, so it survives a web refresh (`ReturnContext` in the module kit).
abstract final class RouteQuery {
  static const returnTo = 'returnTo';
  static const returnLabel = 'returnLabel';

  /// Where to go after signing in or restoring the session. Only same-app
  /// paths are honoured (`authRedirect`).
  static const from = 'from';
}

// Module query keys. View-defining filters live in the URL so they survive a
// web refresh and can be shared (`wiring.md`). Every query parameter name is
// declared here, next to the paths (F15); parsing stays in each feature.

/// `/clients` directory.
abstract final class ClientsQueryKeys {
  static const view = 'view';
  static const search = 'q';
  static const page = 'page';
}

/// `/projects` list and workspace.
abstract final class ProjectsQuery {
  static const status = 'status';
  static const search = 'search';
  static const page = 'page';
  static const clientId = 'clientId';
  static const from = 'from';
  static const to = 'to';
  static const billsPage = 'billsPage';
}

/// Handoff keys the project workspace sends. Advances reads
/// `flow=client&projectId=…&action=record` to open the client receipt form
/// for the project; the other modules receive `projectId` as context.
abstract final class ProjectHandoffQuery {
  static const projectId = 'projectId';
  static const flow = 'flow';
  static const action = 'action';
  static const clientFlow = 'client';
  static const recordAction = 'record';
}

/// `/operations/attendance` register.
abstract final class AttendanceQueryKeys {
  static const date = 'date';
  static const view = 'view';
  static const weekValue = 'week';
  static const matrixValue = 'matrix';
  static const entryValue = 'entry';
  static const status = 'status';
  static const page = 'page';
}

/// `/operations/people` directory.
abstract final class PeopleQueryKeys {
  static const status = 'status';
  static const search = 'q';
  static const page = 'page';

  /// [status] values; absent means everyone.
  static const activeValue = 'active';
  static const inactiveValue = 'inactive';
}

/// `/operations/fleet`.
abstract final class FleetQueryKeys {
  static const status = 'status';

  /// Entry period, `yyyy-MM-dd`.
  static const from = 'from';
  static const to = 'to';
}

/// `/operations/equipment`.
abstract final class EquipmentQueryKeys {
  static const view = 'view';
  static const status = 'status';
}

/// `/money/quotations`. The project workspace hands off with `projectId`.
abstract final class QuotationsQueryKeys {
  static const projectId = 'projectId';
  static const status = 'status';
}

/// `/operations/materials`.
abstract final class MaterialsQueryKeys {
  /// `bills` (default) or `captures`.
  static const view = 'view';

  /// Bill status filter: `draft`, `reviewed`, `posted`.
  static const status = 'status';

  /// Capture state filter: `needsReview`, `confirmed`, ...
  static const state = 'state';

  /// Opens the bill editor for this bill id (handoff from Bills review).
  static const editBill = 'editBill';

  /// Opens a new bill with this project chosen (handoff from the project
  /// workspace's "Add bill").
  static const projectId = 'projectId';

  static const capturesView = 'captures';
}

/// `/money/bills`.
abstract final class BillsQueryKeys {
  /// `draft`, `reviewed`, `posted` or `voided`.
  static const status = 'status';
}

/// `/money/advances`. The project workspace hands off with
/// [ProjectHandoffQuery] values.
abstract final class AdvancesQuery {
  static const flow = 'flow';
  static const projectId = 'projectId';
  static const employeeId = 'employeeId';
  static const status = 'status';
  static const action = 'action';

  /// `action` value that opens the record form once the context loads.
  static const recordAction = 'record';
}

/// `/money/vendors` directory and detail.
abstract final class VendorRouteQuery {
  /// Directory filter: absent for active vendors, [statusAll] to include
  /// archived ones.
  static const status = 'status';
  static const statusAll = 'all';

  /// Vendor detail tab.
  static const tab = 'tab';

  /// Statement period, `yyyy-MM-dd`.
  static const from = 'from';
  static const to = 'to';
}

/// `/money/payroll`.
abstract final class PayrollQueryKeys {
  static const view = 'view';
  static const status = 'status';
  static const page = 'page';
  static const week = 'week';
}

/// `/money/cashbook`. Vendors, payroll and advances hand off with
/// `sourceType=…&sourceId=…&from=…&to=…&returnTo=…&returnLabel=…` to show a
/// payment's cash movement (React `ModulePage.tsx` "View payment source").
abstract final class CashbookQuery {
  static const tab = 'tab';
  static const from = 'from';
  static const to = 'to';
  static const accountId = 'accountId';
  static const filter = 'filter';
  static const search = 'q';
  static const sourceType = 'sourceType';
  static const sourceId = 'sourceId';
}

/// `/money/reports`.
abstract final class ReportsQueryKeys {
  static const view = 'view';
  static const report = 'report';
  static const group = 'group';
  static const search = 'q';
  static const page = 'page';
  static const from = 'from';
  static const to = 'to';
  static const clientId = 'clientId';
  static const projectId = 'projectId';
  static const vendorId = 'vendorId';
  static const employeeId = 'employeeId';
  static const vehicleId = 'vehicleId';
  static const accountId = 'accountId';

  /// [report] value of the client/project ledger statement, which the
  /// project workspace hands off to (`ReportFamily.projectStatement`).
  static const projectStatementValue = 'projectStatement';
}

/// `/account/audit` log filters (`GET /audit`).
abstract final class AuditQueryKeys {
  static const entityType = 'entityType';
  static const entityId = 'entityId';
  static const action = 'action';
  static const from = 'from';
  static const to = 'to';
  static const page = 'page';
}

/// `/money/settlement`. The project workspace hands off with `projectId`.
abstract final class SettlementQuery {
  static const projectId = 'projectId';
  static const status = 'status';
  static const search = 'q';
  static const page = 'page';
}
