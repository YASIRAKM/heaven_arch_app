# Attendance: Current State Audit

**Module:** `lib/features/attendance/` · `test/features/attendance/` (17 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`attendance`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/operations/attendance`), `docs/WorkLedger-Complete-UX-Flow.md` §4.4, §5 Journey C, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Attendance/`, `PeopleControllers.cs` (`AttendanceController`, `endpoints.md` §6.5)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/attendance/presentation/attendance_routes.dart:10-30` mounts `/operations/attendance` (`AttendancePage`, dispatching on `view` = `day`, `week`, `matrix`, `entry`, with `date`, `status`, `employeeId`, `projectId`, `page`) and `:attendanceId` (`AttendanceDetailPage`).
- Nested under `Operations` (`AppModule.attendance`, `SiteWork` roles).

### Architecture Layers
- **Domain:** 11 entity/query/enum files (`AttendanceRecord`, `AttendanceMatrix`, `AttendanceBulkRequest`, `AttendancePeriod`, etc.), `AttendanceRepository`, `AttendanceLookupRepository`, 11 use cases, `AttendanceValidator`.
- **Data:** `AttendanceRemoteDataSourceImpl` (`GET/POST/PUT /attendance`, `POST /attendance/bulk`), `AttendanceLookupRemoteDataSourceImpl` (`GET /employees?isActive=true&pageSize=200`, `GET /projects?pageSize=200`, `GET /business`), 2 repository implementations.
- **Presentation:** `AttendancePage`, `AttendanceRegisterPage`, `AttendanceMatrixPage`, `AttendanceQuickEntryPage`, `AttendanceDetailPage`, `AttendanceFormDialog`, `AttendanceNavigation`; 10 widget files (`AttendanceRegisterView`, `AttendanceMatrixView`, `AttendanceMatrixGrid`, `AttendanceQuickEntryView`, `AttendanceQuickEntryRow`, `AttendanceQuickEntryUnavailableView`, `AttendanceReplaceConfirmDialog`, `AttendanceDetailView`, `AttendanceFormFields`, `attendance_view_tabs.dart`); 11 controllers.

### Cross-Module & Responsive Status
- **Outbound links:** `AttendanceRegisterPage` and `AttendanceMatrixPage` hand off `?week=yyyy-MM-dd&returnTo=...` to `/money/payroll`. `AttendanceDetailPage` links `Open employee` → `/operations/people/:employeeId?returnTo=...`.
- **Responsive & Tests:**
  - `AttendanceRegisterView` uses `ModuleListScaffold` (cards on compact/medium, `RecordsTable` on expanded).
  - `AttendanceMatrixGrid` (`attendance_matrix_grid.dart:29-32`) renders horizontal-scroll `_MatrixTable` on expanded (`>=1024`) and `_EmployeeWeekCard` chips on compact/medium (`<1024`).
  - `AttendanceQuickEntryRow` (`attendance_quick_entry_row.dart:88-118`) switches at `760px` (`Row` vs `Column`) and `AttendanceQuickEntryView` keeps sticky `_SaveBar` inside `SafeArea(top: false)`.
  - **0 `testLayoutMatrix` calls** (`attendance_page_test.dart` & `attendance_detail_page_test.dart` test `400`/`1280` only; `attendance_matrix_page_test.dart` & `attendance_quick_entry_page_test.dart` test `400`/`800`/`1280` light 1.0x only).
