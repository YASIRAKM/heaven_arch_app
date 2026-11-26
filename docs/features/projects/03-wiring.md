# Projects: Wiring

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
The Projects list, picker and workspace use live data through Riverpod, with filters and tabs in the URL,
role-aware actions, invalidation after every write and handoffs (with a way back) to the modules that own
quotations, bills, advances and settlements.

### Sources
02-logic.md use cases; 01-ui.md Views; `docs/features/foundation/f11-shell.md` (routing pattern);
`endpoints.md` §2 and the Access column; UX §4.2 (scoped forms keep context and return to the same section).

### Scope
- In scope: `projects_routes.dart`, `ProjectsListPage`, `ProjectWorkspacePage`, dialogs, query providers, write
  controllers, permissions.
- Out of scope: editing `routes.dart`/`app_router.dart` (foundation), the target modules' screens.

### Design
**Screen binding**
| View | Route | Controller / providers | Use cases | Role rules |
|---|---|---|---|---|
| `ProjectsListView` | `/projects?status&search&page&clientId` | `projectsListProvider`, `projectStatusCountsProvider`, `clientOptionsProvider` | `ListProjects`, `ListClientOptions` | Add: Owner, Admin |
| `ProjectsListView` (picker) | `/projects/workspace[/:tab]` | `projectsListProvider` | `ListProjects` | any member |
| `ProjectWorkspaceView` + tabs | `/projects/:projectId/workspace[/:tab]?from&to&billsPage` | `projectDetailProvider`, `projectLedgerProvider`, `projectQuotationsProvider`, `projectBillsProvider`, `projectSettlementsProvider`, `settlementPreviewProvider`, `projectAssignmentsProvider`, `businessMembersProvider` | read use cases | Settlements tab: Owner, Admin; members: Owner, Admin |

**Actions**
| Callback | Controller method | Use case | Success | Failure |
|---|---|---|---|---|
| Add project | `ProjectFormController.create` | `CreateProject` | close, snackbar, open workspace | inline field errors / message, form stays |
| Edit project | `ProjectFormController.update` | `UpdateProject` | close, snackbar | same; `PROJECT_CLOSED` message |
| Reopen | `ReopenProjectController.reopen` | `ReopenProject` | close, snackbar | message |
| Assign member | `AssignMemberController.assign` | `AssignProjectMember` | close, snackbar | `DUPLICATE_RECORD` message |
| Remove member | `UnassignMemberController.unassign` | `UnassignProjectMember` | close | message |
| Add bill / quotation / credit / settlement, open client, open quotation/bill/settlement | navigation | none | handoff with `projectId` and `returnTo` | n/a |
| Ledger range, bills page, tab | navigation (URL) | none | refetch | n/a |

**Invalidation**
| Action | Providers to invalidate | Why |
|---|---|---|
| Create | `projectsListProvider`, `projectStatusCountsProvider` | new row and counts |
| Update / reopen | `projectDetailProvider(id)`, `projectsListProvider`, `projectStatusCountsProvider` | name, status, area |
| Assign / unassign | `projectAssignmentsProvider(id)`, `projectDetailProvider(id)` | access list, `assignedUserIds` |
| Return from any handoff | detail, ledger, quotations, bills, settlements, preview, assignments | another module may have posted to this project; features cannot invalidate each other's providers |

The return link of every handoff carries `returned=<timestamp>`; a new value re-fetches the workspace
(`didUpdateWidget`). Advances adds the same marker when it links to the workspace ledger.

**Failures:** shared `failureMessage`; not found and forbidden show a way back instead of retry; reads never retry
automatically (`retry: noRetry`), so 404 and 429 are not hammered.

**Roles** (`ProjectPermissions`, from `currentUserRoleProvider`): manage = Owner, Admin; reopen = Owner; draft bills
= Owner, Admin, Supervisor; settlements = Owner, Admin. A closed project disables routine writes.

### Files
`presentation/projects_routes.dart`, `projects_route_query.dart`, `pages/projects_list_page.dart`,
`pages/project_workspace_page.dart`, `pages/project_workspace_dialogs.dart`, `providers/projects_queries.dart`,
`providers/project_mutations.dart`, `providers/project_permissions.dart`.

### Tests
Controllers (create/update/reopen/assign/unassign success and failure, invalidation re-fetches, counts), pages at
400 and 1280 (data, URL filters, viewer and supervisor rules, not found, handoff to Advances with way back,
re-fetch on return, closed project), permissions.

### Dependencies
UI and Logic of this feature (built in the same pass, both pending verify). F11 routes. F5 Auth is not built: the
role is null without a session, which the permissions treat as read-only.

### Risks and open questions
- The skill requires UI and Logic `Verified` before Wiring. All three were written in one pass because the task
  asked for end-to-end delivery before a single serialized verify step; recorded as a deviation.
- Cross-feature invalidation: the `returned` URL marker covers the back link and snackbar, and since the
  2026-11-14 review fix the workspace also re-fetches whenever its shell branch becomes visible again (see Review
  findings). A shared "ledger changed" signal in `core/` would still be cleaner (follow-up; `core/` is not owned
  here). Until then a money write made in another branch is picked up when the workspace is shown again, not
  pushed to it while hidden.
- Query keys live in `projects_route_query.dart` because `routes.dart` may not be edited.

## 2. Review

**Reviewed by:** Claude (self-review) on 2026-11-12

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Wiring:
- [x] Every View callback maps to a controller action or a navigation
- [x] Invalidation map covers every affected screen (cross-module via the return marker)
- [x] Each failure type has a defined UI outcome
- [x] Role rules match the endpoint `Access` column
- [x] Deep links and web refresh work (ids, tab, filters, range and page in the URL)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Workspace kept stale balances after a handoff (shell branches stay alive) | High | `returned` marker re-fetches on return |
| `test/app/app_test.dart` expects placeholders on projects paths | Medium | Not owned here; follow-up for the foundation owner |
| UI/Logic not Verified before Wiring | Medium | Deviation recorded; one verify step covers all three |

**External review, 2026-11-14** (each finding checked against the code and .NET before acting):

| Finding | Severity | Verified? | Resolution |
|---|---|---|---|
| After a receipt in Advances, returning through the Projects nav destination (not the back link or snackbar) left the workspace on the old Remaining project credit, Client advances and ledger. The earlier "High, resolved by `returned` marker" row above was only partly true. | Medium | Confirmed. `app_router.dart` uses `StatefulShellRoute.indexedStack`; go_router 17.5.0 (`route.dart:1632`) keeps inactive branches as `Offstage` + `TickerMode(enabled: false)`; `didUpdateWidget` refreshed only on a changed `returned`. .NET `ProjectService.AddAdvanceAsync` posts the ledger credit and the cash inflow together. | Fixed in `project_workspace_page.dart`: `didChangeDependencies` reads `TickerMode.of(context)` and re-fetches (detail, ledger, quotations, bills, settlements, preview, assignments) when the branch goes from hidden to visible. A branch switch plus a `returned` marker coalesce into one refresh (`_scheduleRefresh`). The suggested `core/` "ledger changed" provider was not built because `core/` is outside this task's file ownership (follow-up). New test: "coming back through the shell nav re-fetches the balance and ledger" (real `StatefulShellRoute.indexedStack`, `goBranch(1)` then `goBranch(0)`). The risk text above is updated so it no longer reads as fully mitigated. |
| Central tracker `docs/features/README.md` lists Projects as Not started x3 | Medium | Confirmed (line 50) | Not changed: the tracker is outside this task's file ownership. Returned as a follow-up: set Projects UI/Logic/Wiring to Verified (2026-11-14) and link this folder. |

### Approval
**Pre-approved:** per the orchestrating workflow's task text, "pre-approved by user on 2026-11-11 (incl.
money/auth)". The user's own message for this run was "continue".

## 3. Execution

### Changes
- `presentation/projects_routes.dart` (list, picker, workspace and tab routes), `projects_route_query.dart`
  (added `returned`), pages and providers listed above. 2026-11-12: workspace re-fetch on return added to
  `project_workspace_page.dart`. 2026-11-14 (review fix): the workspace also re-fetches when its shell branch
  becomes visible again (`didChangeDependencies` + `TickerMode.of`), with one coalesced refresh.
- Tests: `test/features/projects/presentation/providers/project_mutations_test.dart`,
  `project_permissions_test.dart`, `presentation/pages/projects_list_page_test.dart`,
  `project_workspace_page_test.dart`, `helpers/projects_router.dart`.

### Deviations from plan
- Built together with UI and Logic (see Risks).

### Verification
Re-run on 2026-11-14 after the external review fixes (Flutter 3.38.7, Dart 3.10.7 via `C:\flutter\bin\dart.bat`),
from `C:\Users\yasir\projects\heavens_architecture`.

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  0s freezed on 1129 inputs: 1116 skipped, 13 no-op
  3s json_serializable on 2258 inputs: 2221 skipped, 37 no-op; spent 3s analyzing
  1s source_gen:combining_builder on 2258 inputs: 2254 skipped, 4 same; spent 1s tracking
  Built with build_runner/jit in 49s; wrote 8 outputs.
```
(No `@riverpod`/`@freezed`/`@JsonSerializable` declaration changed in this fix pass; the 8 outputs written belong
to other features being edited concurrently.)

```
> C:\flutter\bin\dart.bat format lib/features/projects lib/features/advances test/features/projects test/features/advances
Formatted 166 files (0 changed) in 3.07 seconds.

> flutter analyze lib/features/projects lib/features/advances test/features/projects test/features/advances
Analyzing 4 items...
No issues found! (ran in 20.7s)
```

```
> flutter test test/features/projects
00:45 +127: All tests passed!

> flutter test test/features/projects test/features/advances
01:55 +231: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (output above) |
| Format | Pass (0 files changed) |
| `flutter analyze` (projects and advances lib and test paths) | Pass: `No issues found!` |
| Architecture boundaries (grep: Flutter/Riverpod/Dio in domain; `/data/`, `dart:io`, `print(` in pages and widgets; relative imports) | Pass: no matches in `lib/features/projects` |
| `flutter test test/features/projects` | Pass: 127 tests (126 before plus the shell-branch refresh test) |
| Whole-app `flutter analyze` / `flutter test` | Not run: other features are being built concurrently. `test/app/app_test.dart` (foundation) was failing at the previous run because it expects `ModulePlaceholderPage` on module routes |
| `flutter build web` / `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change in this feature |
| iOS and macOS | Not verified: cannot build on Windows |
| Manual check against the local API | Not done: Auth (F5) is not built, so there is no session |


### Follow-ups
- Update `test/app/app_test.dart` for real module pages (foundation owner).
- A core-level cross-feature invalidation signal (replace the `returned` URL marker and the branch-visibility
  refresh).
- Central tracker `docs/features/README.md` line 50: set Projects to Verified (2026-11-14) x3 (not owned here).
- Move `ProjectsQuery`/`ProjectHandoffQuery` keys into `RouteQuery` in `routes.dart`.

## Integration note (2026-11-18)
Cross-module refresh now goes through the core `LedgerRevision` signal ([F13](../foundation/f13-ledger-revision.md)). This feature's money/ledger writes bump it after the server confirms, and its ledger-derived reads watch it, so open screens in other modules reload. Whole-app checks on 2026-11-18: analyze clean, 3061 tests passed, web, Windows and Android debug builds succeeded (output in F13).
