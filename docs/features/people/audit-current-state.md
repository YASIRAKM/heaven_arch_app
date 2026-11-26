# People & Crew: Current State Audit

**Module:** `lib/features/people/` · `test/features/people/` (12 test/fixture/helper files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`people`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/operations/people`), `docs/WorkLedger-Complete-UX-Flow.md` §4.3, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Employees/`, `PeopleControllers.cs` (`EmployeesController`, `endpoints.md` §6.5)

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/people/presentation/people_routes.dart:10-27` mounts `/operations/people` (`PeoplePage`, with `PeopleRouteQuery` `status`, `q`, `page`) and `:employeeId` (`EmployeeDetailPage`).
- Nested under `Operations` (`AppModule.people`, `SiteWork` roles: Owner, Admin, SiteSupervisor).

### Architecture Layers
- **Domain:** `Employee`, `EmployeeDraft`, `EmployeeListQuery`, `UpdateEmployeeParams`, `WageType`, `EmployeeRepository`, 6 use cases (`GetEmployees`, `GetEmployee`, `CountEmployees`, `CreateEmployee`, `UpdateEmployee`, `ArchiveEmployee`), `EmployeeDraftValidator`.
- **Data:** `EmployeeRemoteDataSourceImpl` (`/employees`, `/employees/{id}`), `EmployeeRepositoryImpl`.
- **Presentation:** `PeoplePage`, `EmployeeDetailPage`, `EmployeeFormDialog`, `ArchiveEmployeeDialog`; `PeopleListView`, `EmployeeDetailView`, `EmployeeFormFields`; 5 controllers (`EmployeeListController`, `EmployeeDetailController`, `EmployeeCountsController`, `SaveEmployeeController`, `ArchiveEmployeeController`).

### F13 / Cross-Module & Responsive Status
- **Cross-module links (`employee_detail_page.dart:56-68`):** `View attendance` → `/operations/attendance?employeeId=<id>&returnTo=...`; `Open payroll` → `/money/payroll?returnTo=...`.
- **F13 gap:** Neither `EmployeeDetailController` nor `EmployeeListController` watches `ledgerRevisionProvider`.
- **Responsive & Tests:** `PeopleListView` uses `ModuleListScaffold` with default `RecordsMediumLayout.cards` (cards on compact `<600` & medium `600..1023`, `RecordsTable` on expanded `>=1024`). `EmployeeDetailView` uses `RecordDetailScaffold` + `DetailFieldLayout.grid`. Forms use `RecordFormDialog` / `ConfirmActionDialog`. **0 `testLayoutMatrix` calls** (`people_page_test.dart:43` and `employee_detail_page_test.dart:30` only test `400x900` and `1280x900` light 1.0x).
