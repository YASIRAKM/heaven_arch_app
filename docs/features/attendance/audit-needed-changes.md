# Attendance: Needed Changes

**Module:** `lib/features/attendance/`, `test/features/attendance/`, `docs/features/attendance/`

## 1. Picker, Quick Entry, Matrix & Handoff Gaps
1. **>200 employee/project picker cap (`attendance_lookup_remote_data_source.dart:27-48`):**
   - `GetAttendanceEmployees` and `GetAttendanceProjects` load only page 1 (`pageSize: 200`) with no search. Add searchable/paged pickers (like `PartyPickerDialog`) so crews/projects >200 aren't truncated.
2. **Quick Entry missing gaps (`AttendanceQuickEntryView` / `AttendanceQuickEntryPage`):**
   - Ignores URL `query.projectId` / `query.employeeId` context when launched from a project or employee.
   - No per-row `note` input (`BulkAttendanceRequest.Note` exists in API; overwriting replaces existing notes).
   - Missing `Review payroll` handoff button on `AttendanceQuickEntryPage` (unlike Register and Matrix pages).
3. **Matrix UX gaps (`attendance_matrix_grid.dart`, `attendance_matrix_view.dart`):**
   - In `_MatrixTable` (`>=1024`), `_HeaderRow` and `_TotalsRow` are inside `ListView.builder`, so column headers scroll out of sight vertically on long crews; pin the header row above the vertical list (matching `RecordsTable`).
   - `_MatrixScopeNotice` (`attendance_matrix_view.dart:223-225`) displays generic `"one employee or project"` instead of resolving the filtered name like `_ScopeNotice` in `attendance_register_view.dart:255-281`.
4. **Payroll return link & audit history:**
   - `AttendanceNavigation.payroll` sends `returnTo` to `/money/payroll`, which `PayrollPage` currently ignores (tracked in `payroll/audit-needed-changes.md`).
   - `AttendanceDetailView` (`attendance_detail_view.dart:117-132`) has no link to `/account/audit?entityType=AttendanceRecord&entityId=...` for Owner/Admin.

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` coverage:** `test/features/attendance/` has **0 `testLayoutMatrix` calls**. Add `testLayoutMatrix` (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) across `AttendanceRegisterView`, `AttendanceMatrixView`, `AttendanceQuickEntryView`, `AttendanceDetailView`, and `AttendanceFormDialog`.

## 3. Stale Documentation & Open Questions
- Update `docs/features/attendance/04-quick-entry-matrix.md:80-81,292-293` (`matrixValue`/`entryValue` are already in `routes.dart:207-208`) and `attendance/README.md:30-36`.
- **Open Product / API Questions:**
  - **B5:** `"Needs review"` flag/query (no API field); search bar on Register (`GET /attendance` has no `search` param); weekly matrix endpoint (currently client-built, 2000-row cap); split project allocation; edit `reason` & non-Admin correction history (`GET /audit` is `ManageOperations`); business timezone for `"today"`.
  - **API observation (`AttendanceService.BulkAsync:107-143`):** Server skips `CheckProjectAsync` when `ProjectId == null` and doesn't check `Employee.IsActive` on bulk (Flutter enforces both client-side).
