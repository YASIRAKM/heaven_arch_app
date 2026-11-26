# Projects: Current State Audit

**Module:** `lib/features/projects/` · `test/features/projects/`
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`projects`), `src/components/ModulePage.tsx`, `src/components/ProjectWorkspace.tsx`, `src/app/App.tsx`, `docs/WorkLedger-Complete-UX-Flow.md` §4.2, §5, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Projects/`, `ProjectsController.cs`, `docs/api/endpoints.md` §6.2

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/projects/presentation/projects_routes.dart` mounts `/projects` (`ProjectsListPage`), `/projects/workspace` + `/projects/workspace/:tab` (`ProjectsListPage(pickerMode: true)`), and `/projects/:projectId/workspace` + `/projects/:projectId/workspace/:tab` (`ProjectWorkspacePage`).
- Primary destination `AppModule.projects` with `Projects` and `Workspace` nested items (`app_navigation.dart`).

### Architecture Layers
- **Domain:** 11 entity/query files, 4 repository interfaces (`ProjectsRepository`, `ProjectAccessRepository`, `ProjectAttachmentsRepository`, `ProjectWorkspaceRepository`), **18 use cases**.
- **Data:** `ProjectsRemoteDataSource`, 7 model files, 4 repository implementations.
- **Presentation:** `ProjectsListPage`, `ProjectWorkspacePage`, `project_workspace_dialogs.dart`, `project_files_flows.dart`; 13 widget files (`ProjectsListView`, `ProjectWorkspaceView`, `OverviewTabView`, `PlansTabView`, `QuotationsTabView`, `BillsTabView`, `LedgerTabView`, `SettlementsTabView`, `PlanUploadDialog`, `StatementExportResultDialog`, `LedgerEntryTile`, `InlineAsync`, `WorkspaceTab`); 5 provider files.

### F13 / F14 / Cross-Module & Responsive Status
- **F13 & shell refresh:** `projects_queries.dart:38-183` watches `ledgerRevisionProvider` and `DataTopic.{projects,clientNames,clients,settlements}`. `ProjectFormController` and `ReopenProjectController` bump `ledgerRevisionProvider` (`project_mutations.dart:43,65,96`). `ProjectWorkspacePage.didChangeDependencies` (`project_workspace_page.dart:105-163`) re-fetches workspace providers when `TickerMode` activates in `StatefulShellRoute.indexedStack`.
- **F14:** `PlanUploadDialog` uses `filePickerServiceProvider` (`project_files_flows.dart:91-93`); opening plans and statement exports uses `externalLinkLauncherProvider` (`project_files_flows.dart:49,256`).
- **Cross-module links (`project_workspace_page.dart`):** Links to `clientProfileName`, `materialsName?projectId=`, `billDetailName`, `quotationsName?projectId=`, `quotationDetailName`, `advancesName?projectId=&flow=client&action=record`, `settlementName?projectId=`, `settlementDetailName`, and `reportsName?report=projectStatement&clientId=&projectId=`.
- **Responsive & Tests:** `ProjectsListView`, `QuotationsTabView`, and `BillsTabView` default to `RecordsMediumLayout.cards` (`600..1023`). **0 `testLayoutMatrix` calls** in `test/features/projects/` (no `presentation/widgets/` test suite; page tests only check `400x900` and `1280x900` at 1.0 scale light mode).
