# Advances: Current State Audit

**Module:** `lib/features/advances/` · `test/features/advances/` (20 `.dart` files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`advances`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/money/advances`), `docs/WorkLedger-Complete-UX-Flow.md` §4.10, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Projects/`, `Features/Employees/`, `Features/Cashbook/`, `docs/api/endpoints.md` §6.2, §6.5

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/advances/presentation/advances_routes.dart:11-17` mounts `/money/advances` (`AdvancesPage`), parsing `flow` (`client` | `employee`), `projectId`, `employeeId`, `status`, `action` (`record`), and `ReturnContext`.
- Nested under `Money` (`AppModule.advances`); `SiteSupervisor` and `Viewer` are denied write actions and employee-advance reads (`AdvancePermissions`).

### Architecture Layers
- **Domain:** `ClientAdvance`, `ClientAdvanceDraft`, `EmployeeAdvance`, `EmployeeAdvanceDraft`, `AdvanceProject`, `AdvanceProjectSummary`, `AdvanceEmployee`, `CashAccountOption`, 3 repositories, 10 use cases.
- **Data:** `AdvancesRemoteDataSourceImpl` (`/projects/{id}/advances`, `/employees/{id}/advances`, `/cancel`, `/projects`, `/employees`, `/cash-accounts`), `AdvancesRepositoriesImpl`.
- **Presentation:** `AdvancesPage`, `advance_dialogs.dart`, `ClientReceiptsView`, `EmployeeAdvancesView`, `AdvancePartyPanel`, `AdvanceDetailDialog`, `PartyPickerDialog` (debounced server search + paging — **supports >200 projects/employees**), `AdvanceFormFields`; `advances_queries.dart`, `advances_mutations.dart`, `advance_permissions.dart`, `advances_providers.dart`.

### F13 / Cross-Module & Responsive Status
- **F13:** All 7 query providers (`advances_queries.dart:27-97`) watch `ledgerRevisionProvider`; all 3 mutation controllers (`advances_mutations.dart:49,82,131`) bump `ledgerRevisionProvider` on confirmation.
- **Cross-module links:** Handles `?flow=client&projectId=&action=record` from `Projects`; links to `ProjectWorkspace` (`ledger` tab) from receipt detail and snackbar; opens Cashbook (without `sourceType`/`sourceId`).
- **Responsive & Tests:** Uses `ModuleListScaffold` (cards on compact/medium, `RecordsTable` on expanded), `ModuleTabBar` for dual-flow selector, `PartyPickerDialog` (`ModuleDialogFrame` full-screen on compact), `RecordFormDialog`. **0 `testLayoutMatrix` calls** (`advances_page_test.dart:90` and `party_picker_dialog_test.dart:50` test `400x900` and `1280x900` light 1.0x only).
