# Clients: Wiring

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
The Clients directory and profile run on real API data, with create, edit, archive and add-project working end to
end, role-aware actions, URL-backed list filters and failure handling.

### Sources
- [01-ui.md](01-ui.md) and [02-logic.md](02-logic.md) (both executed in this pass; UI and Logic are not yet Verified,
  so this stage was built in the same pass under the user's pre-approval, and the serialized verify step checks all
  three together).
- `docs/features/foundation/f11-shell.md` routing pattern (edit only `clients_routes.dart`; paths from `AppRoutes`),
  `f12-module-kit.md` usage guide.
- `../HeavenArchitecture/docs/api/endpoints.md` §2 and the `Access` column of §6.2 Clients.
- `.claude/rules/wiring.md`, `riverpod.md`.

### Design

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|
| `ClientsListView` | `/clients?view=&q=&page=` (`AppRoutes.clients`) | `ClientsListController(ClientsListArgs)`, `ActiveClientCountController` | `GetClients` | Add client: Owner, Admin |
| `ClientProfileView` | `/clients/:clientId` (`AppRoutes.clientProfile`) | `ClientProfileController(clientId)`, `ClientProjectsController(clientId)` + `ClientProjectsPage(clientId)` | `GetClient`, `GetClientProjects` | Edit, Archive, Add project: Owner, Admin |
| Client form dialog | from list or profile | `ClientEditorController` | `CreateClient`, `UpdateClient` | Owner, Admin |
| Add project dialog | from profile | `CreateClientProjectController` | `CreateClientProject` | Owner, Admin |
| Archive confirmation | from profile | `RemoveClientController` | `RemoveClient` | Owner, Admin |

Role: `currentUserRoleProvider`; `canManageClientsProvider` is true for Owner and Administrator only. A null or
unknown role fails closed (actions disabled with a reason) until Auth Wiring feeds the role.

**Actions**
| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|
| `onSearchChanged` | page debounces 350 ms, then `go` with `q` | `GetClients` | list reloads | list error state with retry |
| `onFilterChanged` | `go` with `view` | `GetClients` | list reloads | same |
| `onPageChanged` | `go` with `page` | `GetClients` | page shown | same |
| `onRetry` (list) | `ref.invalidate` the list instance | `GetClients` | data | error |
| `onOpenClient` | `goNamed(clientProfile)` | | profile | |
| `onAddClient` | dialog → `ClientEditorController.save` | `CreateClient` | dialog closes, snackbar, go to the new profile | fields inline, other failures in the form callout, input kept |
| `onEdit` | dialog → `ClientEditorController.save(clientId)` | `UpdateClient` | dialog closes, snackbar, profile refreshed | same; `INVALID_STATE` message in the callout |
| `onArchive` | confirm → `RemoveClientController.remove` | `RemoveClient` | archived: snackbar, profile refreshed; deleted: snackbar, back to list | failure in the dialog callout |
| `onAddProject` | dialog → `CreateClientProjectController.create` | `CreateClientProject` | dialog closes, snackbar, owned projects and count refreshed | as for forms |
| `onOpenProject` | `go` to `/projects/:projectId/workspace` with `returnTo` the profile | | project workspace | (Projects module) |
| `onProjectsPageChanged` | `ClientProjectsPage.set` | `GetClientProjects` | page shown, old rows kept while loading | card error with retry |
| `onBackToList`, `onReturn` | `goNamed(clients)` / `go(returnTo)` | | | |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Create client | `clientsListControllerProvider` (all), `activeClientCountControllerProvider` | new row and count |
| Update client | `clientsListControllerProvider`, `clientProfileControllerProvider(id)` | name/contact shown in both |
| Remove client | `clientsListControllerProvider`, `activeClientCountControllerProvider`; when archived also `clientProfileControllerProvider(id)`, `clientProjectsControllerProvider(id)` | row archived or gone; a deleted client has no profile to refetch |
| Create project | `clientProjectsControllerProvider(id)`, `clientProfileControllerProvider(id)`, `clientsListControllerProvider` | owned list and `projectCount` |

The Projects module's list also shows the new project and the client's name. Clients may not import another
feature's presentation, so that invalidation is a follow-up (a shared "projects changed" signal in `core/`).

**Failures**: list and profile through the kit's `AsyncValueView` (`failureMessage`; not found and forbidden show a
way back, no retry); forms and confirmation show `ValidationFailure.fields` inline and everything else in the dialog
callout; `UNAUTHENTICATED` is handled by the session flow (F5). Providers use `retry: null`-returning retry so a
failure waits for the user's Retry (no automatic hammering, `RATE_LIMITED` safe).

**Deep links**: list filters in the URL (`view=all`, `q`, `page`); profile by id; handoff back from the project
workspace through `returnTo`/`returnLabel`. Query keys are defined in `clients_routes.dart` (`ClientsQueryKeys`)
because `routes.dart` is not editable by module agents (follow-up to move them).

### Files
`presentation/providers/{clients_providers,clients_retry,client_permissions,clients_list_controller,active_client_count_controller,client_profile_controller,client_projects_controller,client_editor_controller,remove_client_controller,create_client_project_controller}.dart`,
`presentation/models/clients_list_args.dart`,
`presentation/pages/{clients_page,client_profile_page,client_form_dialog,client_project_form_dialog,remove_client_dialog}.dart`,
`presentation/clients_routes.dart`.

### Tests
Controllers (load success/failure, each write success/failure, invalidation, role provider), pages at 400 and 1280
(states, actions reach use cases through a mocked repository, role gating, form keeps input and shows field errors),
router (deep link to `/clients/:id`, `?view=all&q=` parsing, unknown id → not found with way back).

### Dependencies
F11 routes, F12 kit, `currentUserRoleProvider`, `idempotencyKeyGeneratorProvider` (the kit requires a generator; the
keys are not sent because no Clients endpoint is idempotent).

### Risks and open questions
- Role is null until Auth Wiring; all write actions are disabled until then (fail closed).
- Cross-feature invalidation of the Projects list (follow-up).
- Manual check against the local API not run in this step.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (self-review; no independent subagent was available in this run).

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (URL state survives refresh)
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action (table above)
- [x] Invalidation map covers every affected screen inside this feature; Projects list is a recorded follow-up
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column (writes Owner, Admin; reads any member)
- [x] Deep links and web refresh work (ids and filters in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `wire-feature` requires UI and Logic Verified first | Medium | User pre-approved all stages in one pass; verification runs on all three together and none is marked Verified before it |
| Riverpod 3 retries failed providers automatically | Medium | Feature providers set a retry function that returns null |
| Shell global search not combined | Low | Recorded as a known gap |
| Success closes dialogs only after the server confirms | High | Dialog hosts pop from `ref.listen` on the controller's data state |

#### Review findings, 2026-11-12 (external review, fixed in this pass)
| Finding | Severity | Checked against | Verdict | What was done |
|---|---|---|---|---|
| Projects created in one module leave the other module stale (`create_client_project_controller.dart:29-34` only invalidated Clients providers; `ProjectFormController.create` only Projects providers; the shell keeps all branches alive) | Medium | `create_client_project_controller.dart`; `projects/presentation/providers/project_mutations.dart:37-41`; `app/router/app_router.dart` (`StatefulShellRoute.indexedStack`); .NET `ProjectService.CreateAsync`, `ClientService.ListAsync/GetAsync` count non-archived projects per client | Correct | Clients side fixed: `CreateClientProjectController` now also invalidates `projectsListProvider` and `projectStatusCountsProvider` (test: `clients_mutation_controllers_test.dart` "creates through the Projects use case and refreshes both modules"). The Projects side (`ProjectFormController.create` invalidating `clientsListControllerProvider`, `clientProfileControllerProvider(clientId)`, `clientProjectsControllerProvider(clientId)`) is in `lib/features/projects/`, which this agent may not edit: follow-up for the Projects owner |

#### Review findings, 2026-11-14 (external review)
| # | Finding | Severity | Checked against | Verdict | What was done |
|---|---|---|---|---|---|
| 1 | Client create/rename/archive leaves the Projects module stale: owner picker (`clientOptionsProvider`), project rows (`projectsListProvider`) and project detail (`projectDetailProvider`) keep the old client data because the shell keeps every branch mounted | Medium | `client_editor_controller.dart:35-40`, `remove_client_controller.dart:26-35` (only Clients providers invalidated); `projects/presentation/providers/projects_queries.dart:72-74,123-132`; `projects_list_page.dart:165-170`; .NET `ProjectService.cs:53-54,79,107` (`ToDto(p.Client.Name)`), `ClientService.cs:24-27` (`GET /clients` hides archived), `ClientService.cs:69-81` (archive vs delete) | Correct | Fixed. New `ProjectsModuleRefresh` in `presentation/providers/projects_module_link.dart`, called after a confirmed success only. Scoped to what the server data actually changes: create -> owner picker; update -> owner picker, project rows, all project details (rows and detail carry `ClientName`); remove (archive or delete) -> owner picker (`ProjectDto` has no client-archived field, and a delete is only possible without project history, so rows do not change). Project create from a profile now goes through the same helper (`afterProjectCreated`: list + status counts, unchanged behaviour). Tests: `clients_mutation_controllers_test.dart` group "client changes refresh the Projects module" (create, rename, archive, failed save refreshes nothing). The finding's preferred form, a signal exposed by the Projects feature, needs an edit in `lib/features/projects/` (not owned by this agent): follow-up |
| 2 | Clients presentation imports Projects presentation (provider wiring, query providers, form specs, labels), which `architecture.md` "Cross-feature use: domain only" forbids | Medium | `architecture.md`; imports in `client_profile_controller.dart:7`, `create_client_project_controller.dart:8-9`, `client_project_form_dialog.dart:11`, `client_status_style.dart:3`, `owned_projects_card.dart:7`; `projects/presentation/providers/projects_providers.dart` (only place naming `ProjectsRepositoryImpl`) | Correct, partially fixed | Both fixes the finding offers need files outside this agent's ownership: moving the use-case wiring, `ProjectFormFields` and `project_labels.dart` into `core/`/`shared/`/a new feature; or wiring Clients' own providers over `ProjectsRepository`, which still needs a concrete `ProjectsRepositoryImpl` (Projects `data/`, a worse violation) or a duplicate Projects data layer in Clients (removed by the 2026-11-12 review to keep one request mapper). Finding 1 also needs the Projects read caches by name. Done inside the feature: every Projects `presentation/` import is now confined to two documented seam files, `presentation/providers/projects_module_link.dart` (use cases `clientProjectsListerProvider`, `clientProjectCreatorProvider`, and `ProjectsModuleRefresh`) and `presentation/widgets/project_display.dart` (`OwnedProjectLabels`, `ClientProjectForm`). Controllers, the dialog and the widgets now import only Projects `domain/` plus these seams, so the real move is a two-file change. The rule is still broken in those two files; recorded as a follow-up, not claimed fixed |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Controllers: `presentation/providers/clients_list_controller.dart` (`ClientsListController(ClientsListArgs)`,
  `ActiveClientCountController`), `client_profile_controller.dart` (`ClientProfileController(clientId)`,
  `ClientProjectsPage(clientId)`, `ClientProjectsController(clientId)`), `client_editor_controller.dart`,
  `remove_client_controller.dart`, `create_client_project_controller.dart`, `client_permissions.dart`
  (`canManageClients`, `canManageClientsForSessionProvider`), `clients_retry.dart` (`clientsNoRetry`,
  `valueOrThrow`).
- Pages: `presentation/pages/clients_page.dart`, `client_profile_page.dart`; dialog hosts `client_form_dialog.dart`,
  `client_project_form_dialog.dart`, `remove_client_dialog.dart`.
- Routes: `presentation/clients_routes.dart` now builds `ClientsPage` (args from `view`, `q`, `page`) and
  `ClientProfilePage` (id from the path, `ReturnContext.fromUri`). No shared router file was edited.
- Tests: `test/features/clients/presentation/providers/clients_controllers_test.dart`,
  `clients_mutation_controllers_test.dart` (success, failure, invalidation), `presentation/pages/clients_page_test.dart`,
  `client_profile_page_test.dart` (through the real routes in a `GoRouter`: deep links, URL filters, debounce, row
  navigation, role gating, create flow, server field error kept on the form, not found with way back, handoff to the
  project workspace with `returnTo`, archive and delete outcomes, failed archive stays open), helper
  `test/features/clients/helpers/clients_router.dart`.

### Deviations from plan
1. Search debounce lives in the Page's `State` (a `Timer`, cancelled in `dispose`), because the list state is the URL
   and the controller is keyed by it; the debounced text is written to the URL, which then selects the controller.
2. Dialogs close from `ref.listen` on their mutation controller once the server confirms; the snackbar and any
   navigation follow from the dialog's result in the page callback, not from a page-level `ref.listen`.
3. `ClientsQueryKeys` live in `presentation/models/clients_list_args.dart` (not in `clients_routes.dart`) so the
   args model can read them without importing the routes file.
4. Owner-only actions are disabled, not hidden, so a Viewer sees the action and the reason (React shows the same
   buttons disabled with a title).
5. `ActiveClientCountController` lives in `clients_list_controller.dart` and `ClientProjectsController` /
   `ClientProjectsPage` in `client_profile_controller.dart`, not in the separate files the plan listed; each file
   still holds one screen's state.
6. 2026-11-12 (continuation audit): `RemoveClientController` refreshes the profile and owned projects only when the
   server archived the client. After a delete the profile refetch would 404 and flash "not found" while the page
   returns to the list. Test added: `clients_mutation_controllers_test.dart` "reports deleted and does not refetch the
   gone profile".
7. 2026-11-12 (review findings): a client's projects now go through the Projects feature. `ClientProjectsController`
   calls `listProjectsProvider` (`ListProjects`, `GET /projects?clientId=`), `CreateClientProjectController` calls
   `createProjectProvider` (`CreateProject`) and invalidates `projectsListProvider` and `projectStatusCountsProvider`,
   and the Add project dialog uses `ProjectFormFields.forEdit()` (locked owner plus the shared fields) and
   `ProjectFormFields.draftOf`. This imports Projects `presentation/providers/` and `presentation/widgets/`
   (`project_form.dart`, `project_labels.dart`), which `architecture.md` "Cross-feature use: domain only" does not
   allow. It was chosen because the finding requires invalidating Projects providers and reusing its form, and the
   rule's alternative (move the shared part into `core/` or a new feature) is outside this agent's file ownership.
   Recorded as a follow-up. No Projects `data/` class is named in Clients.
   Owned projects now load from `GET /projects?clientId=` instead of `GET /clients/{id}/projects`: .NET
   `ProjectService.ListForClientAsync` sets `query.ClientId` and calls `ListAsync`, so rows, order, archived filter
   and role filtering are the same; it only adds a 404 for an unknown client, which the profile already shows.
   The Add project status now defaults to Active (the Projects form's default); before, it started empty.
   Test added: `client_profile_page_test.dart` "Add project uses the Projects form with the owner locked".
8. 2026-11-14 (review findings 1 and 2): Projects coupling moved behind `projects_module_link.dart` and
   `project_display.dart` (see Review findings, 2026-11-14). `ClientEditorController` and `RemoveClientController`
   now also refresh the Projects owner picker, and a rename refreshes project rows and details. No change outside
   `lib/features/clients/` and `test/features/clients/`.

### Verification
Re-verified 2026-11-14 after the 2026-11-14 review-finding fixes (scoped to this feature; other features are being
edited concurrently):

| Check | Result |
|---|---|
| Codegen | Pass: `C:/flutter/bin/dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 29s; wrote 12 outputs.` |
| Format | Pass: `dart format lib/features/clients test/features/clients` -> `Formatted 71 files (0 changed) in 0.37 seconds.` |
| `flutter analyze` | Pass: `flutter analyze lib/features/clients test/features/clients` -> `No issues found! (ran in 7.6s)` |
| Architecture boundaries | Pass for the verify-skill greps (no Flutter/Riverpod/Dio in `domain/`, no Projects `data/` import, no `dart:io`, no `print(`). Projects `presentation/` is imported only by `projects_module_link.dart` and `project_display.dart`; this is still outside the `architecture.md` cross-feature rule (finding 2, follow-up) |
| `flutter test` | Pass: `flutter test test/features/clients` -> `00:33 +148: All tests passed!` (144 before plus the 4 new Projects-refresh tests) |
| `flutter build web` / `windows` | Not run: no plugin, platform or `pubspec.yaml` change |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not run |

Earlier run, 2026-11-12:
Re-verified 2026-11-12 after the review-finding fixes below (scoped to this feature; other features are being
edited concurrently):

| Check | Result |
|---|---|
| Codegen | Pass: `C:/flutter/bin/dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 26s; wrote 56 outputs.` |
| Format | Pass: `dart format lib/features/clients test/features/clients` -> `Formatted 68 files (0 changed)` (final run) |
| `flutter analyze` | Pass: `flutter analyze lib/features/clients test/features/clients` -> `No issues found! (ran in 3.5s)`. The first run after the edit reported 7 issues (2 unused `decimal` imports, 3 `directives_ordering`, 2 `duplicate_named_argument` in the page tests from a scripted edit); all were in tests and all were fixed, no `lib/` change |
| Architecture boundaries | Pass for the verify-skill greps over `lib/features/clients` (no Flutter/Riverpod/Dio in `domain/`, no `/data/` in pages/widgets, no `dart:io`, `print(`, `Dio(` etc.). Note: `presentation/` now imports Projects `presentation/` files (see 03-wiring.md Deviation 7), which `architecture.md` "Cross-feature use" does not allow; the verify skill has no grep for it |
| `flutter test` | Pass: `flutter test test/features/clients` -> `00:32 +144: All tests passed!` (first run `+143 -1`: the new create test expected `getClients` twice, but a project create does not invalidate the active-client count, so the assertion was corrected to once) |
| `flutter build web` / `windows` | Not run: no plugin, platform or `pubspec.yaml` change |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not run |

Earlier run, before the review-finding fixes:

Verify step run 2026-11-12 over all three Clients stages together (UI, Logic, Wiring).

First `flutter test` run failed 2 tests (the same test at 400 and 1280 wide):
`client_profile_view_test.dart` "shows identity, contact, notes and owned projects" expected exactly one
`CLIENT PROFILE` text but found 2. The shared `PageHeader` (lib/shared/widgets/page_header.dart:98) upper-cases the
"Client profile" eyebrow, and `ProfileSummaryCard` shows its own `CLIENT PROFILE` kicker; both appear in the React
source (`ModulePage.tsx:158` eyebrow, `:163` kicker), so the UI was correct and the assertion was stale. Fix: the test
now expects `findsNWidgets(2)`. No `lib/` change.

| Check | Result |
|---|---|
| Codegen | Pass: `C:/flutter/bin/dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 27s; wrote 24 outputs.` |
| Format | Pass: `dart format lib/features/clients test/features/clients` -> first run `Formatted 84 files (3 changed)` (whitespace only: `create_client_project.dart`, `clients_repository_impl_test.dart`, `client_profile_page_test.dart`); re-run `Formatted 84 files (0 changed)` |
| `flutter analyze` | Pass: `flutter analyze lib/features/clients test/features/clients` -> `No issues found! (ran in 4.0s)` (scoped to this feature; other features are being built concurrently) |
| Architecture boundaries | Pass: Grep over `lib/features/clients` found no `package:flutter/`, `riverpod` or `package:dio` in `domain/`, no `/data/` import in `presentation/pages` or `widgets`, no `dart:io`, no `print(`, no `Dio(`/`SharedPreferences.getInstance(`/`FlutterSecureStorage(`/`Connectivity(` |
| `flutter test` | Pass: `flutter test test/features/clients` -> `00:27 +163: All tests passed!` (first run `+161 -2: Some tests failed.`, fixed, see below) |
| `flutter build web` | Not run: no plugin, platform or `pubspec.yaml` change in this feature; whole-app build is shared with features still being built concurrently |
| `flutter build windows` | Not run: same reason |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check against local API | Not run |

### Follow-ups
- Move `ClientsQueryKeys` into `RouteQuery` (`routes.dart`).
- Projects feature: `ProjectFormController.create` must also invalidate `clientsListControllerProvider`,
  `clientProfileControllerProvider(clientId)` and `clientProjectsControllerProvider(clientId)` (Clients side done
  2026-11-12). `update` and `reopen` change the status shown on the owned-projects card too.
- Move the shared project write/refresh path (and `ProjectFormFields`, `project_labels.dart`) into `core/`/`shared/`
  or a shared feature so Clients no longer imports Projects `presentation/` (see Deviation 7). Since 2026-11-14 only
  `presentation/providers/projects_module_link.dart` and `presentation/widgets/project_display.dart` need changing.
- Projects feature (or `core/`): expose a client-change signal or invalidation hook so `ProjectsModuleRefresh` no
  longer names Projects read providers (review finding 1, 2026-11-14).

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
