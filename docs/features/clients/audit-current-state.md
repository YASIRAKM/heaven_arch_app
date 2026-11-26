# Clients: Current State Audit

**Module:** `lib/features/clients/` · `test/features/clients/` (17 test/fixture/helper files)
**React/UX source:** `../workledger-operations/src/data/modules.ts` (`clients`), `src/components/ModulePage.tsx`, `src/app/App.tsx` (`/clients`, `/clients/:clientId`), `docs/WorkLedger-Complete-UX-Flow.md` §4.1, §5 Journey A, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Clients/`, `ClientsController.cs`, `Features/Projects/`

## 1. What Currently Exists

### Routes & Entry Points
- `lib/features/clients/presentation/clients_routes.dart` mounts `/clients` (`ClientsPage`) and `/clients/:clientId` (`ClientProfilePage`, supporting `ReturnContext.fromUri`).
- Top-level `Clients` destination in `AppModule.clients`.

### Architecture Layers
- **Domain:** `Client`, `ClientInput`, `ClientRemoval`, `ClientsQuery`, `ClientsRepository`, 5 use cases (`GetClients`, `GetClient`, `CreateClient`, `UpdateClient`, `RemoveClient`). Owned-project listing and creation consume `Projects` domain abstractions via `lib/app/di/feature_bindings.dart:19-21` (F15 clean).
- **Data:** `ClientsRemoteDataSource` (`/clients`, `/clients/{id}`), `ClientsRepositoryImpl`, 3 models (`ClientModel`, `ClientRemovalModel`, `ClientRequestModel`).
- **Presentation:** `ClientsPage`, `ClientProfilePage`, `ClientFormDialog`, `ClientProjectFormDialog`, `RemoveClientDialog`; views (`ClientsListView`, `ClientProfileView`, `OwnedProjectsCard`, `ClientFormFields`, `ClientStatusStyle`, `ProjectDisplay`); controllers (`ClientsListController`, `ActiveClientCountController`, `ClientProfileController`, `ClientProjectsPage`, `ClientProjectsController`, `ClientEditorController`, `RemoveClientController`, `CreateClientProjectController`, `ProjectsModuleRefresh`).

### F13 / F14 / Cross-Module & Responsive Status
- **F13:** `ClientsListController`, `ClientProfileController`, and `ClientProjectsController` watch `ledgerRevisionProvider` (`clients_list_controller.dart:19`, `client_profile_controller.dart:19,43`). `ProjectsModuleRefresh` (`projects_module_link.dart:44-60`) bumps `DataTopic.clients`, `DataTopic.clientNames`, and `DataTopic.projects`.
- **Links:** `ClientProfilePage` opens `AppRoutes.projectWorkspace` with `returnTo` back to `/clients/:clientId` (`client_profile_page.dart:94-108`).
- **Responsive & Tests:** `ClientsListView` uses `mediumLayout: RecordsMediumLayout.table` (`clients_list_view.dart:75`: cards on compact `<600`, horizontal-scroll table on medium `600..1023` & expanded `>=1024`). `ClientProfileView` uses `RecordDetailLayout` (1-col compact, 2-col expanded) + `OwnedProjectsCard`. Forms use `RecordFormDialog` / `ModuleDialogFrame`. Both `clients_list_view_test.dart:161` and `client_profile_view_test.dart:187` pass `testLayoutMatrix`.
