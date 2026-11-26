# F11 Shell and routing

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Replace the sample Home and Settings shell with WorkLedger's four destinations (Clients, Projects, Operations,
Money) and their nested module navigation. It must work on compact, medium and expanded widths, show modules by role,
and set up a routing pattern so each of the 15 module features owns its routes without editing shared router files.

### Sources
- `../workledger-operations/src/app/navigation.ts`: `primaryNavigation`, `nestedNavigation`, `getPrimaryKey`,
  `getModuleTitle`.
- `../workledger-operations/src/components/AppShell.tsx`: desktop sidebar with nested module list, top bar
  (breadcrumb, global search with ⌘K, notifications, demo role switcher, theme toggle), compact module strip, mobile
  bottom nav.
- `../workledger-operations/src/app/App.tsx`: the route table and the redirects `/` → `/projects/workspace`,
  `/operations` → `/operations/people`, `/money` → `/money/bills`, `*` → `/projects/workspace`.
- `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` sections 2 (shell, responsive navigation), 3, 8
  (roles), 9 (sitemap), 10 (global shell checklist).
- `../HeavenArchitecture/docs/api/endpoints.md` section 2 and the `Access` column of every GET, for role visibility.
- Rules: `platforms.md`, `react-to-flutter.md` (four destinations, keep React paths, no role switcher or demo copy).

### Scope
- In scope: navigation catalog, shell (rail or bottom bar, nested module navigation, top bar with breadcrumb, global
  search and theme toggle), all module route paths, one `<feature>_routes.dart` per module with placeholder pages,
  path aliases, role-aware visibility and a role guard, not-found page, removal of `features/home` and
  `features/settings`.
- Out of scope: the account menu and sign-in guard (Auth Wiring, awaiting approval), module screens, notifications
  (the prototype's bell only shows a demo toast; there is no notifications endpoint), the demo role switcher, the
  "Demo mode" card and prototype footer (demo copy is banned).

### Design

**Navigation catalog** (`lib/app/router/app_navigation.dart`): `PrimaryDestination` (four, in React order) and
`AppModule` (15). Each module item has the React label, path and Lucide icon. Projects has two nested items,
Projects and Workspace, as in `nestedNavigation.projects`. Titles follow `getModuleTitle`.

**Role visibility.** The UX spec says not to fill role gaps with assumptions, so visibility comes from the API: a module
is shown when the role can call at least one GET that backs it (`endpoints.md` Access column).

| Module | Backing GETs | Owner, Admin | Supervisor | Viewer |
|---|---|---|---|---|
| Clients | `/clients` any member | yes | yes | yes |
| Projects | `/projects` any member | yes | yes | yes |
| People | `/employees` Owner, Admin, Supervisor | yes | yes | no |
| Attendance | `/attendance` Owner, Admin, Supervisor | yes | yes | no |
| Materials | `/captures` O/A/S, `/material-bills` any member | yes | yes | yes |
| Fleet | `/vehicles` Owner, Admin | yes | no | no |
| Equipment | `/assets-and-expenses` any member | yes | yes | yes |
| Quotations | `/quotations` any member | yes | yes | yes |
| Bills | `/material-bills` any member | yes | yes | yes |
| Advances | `/projects/{id}/advances` any member | yes | yes | yes |
| Vendors | `/vendors` any member | yes | yes | yes |
| Payroll | `/payroll/*` Owner, Admin | yes | no | no |
| Cashbook | `/cashbook` Owner, Admin | yes | no | no |
| Reports | `/reports/projects/{id}/statement`, `/reports/profit-loss` any member | yes | yes | yes |
| Settlement | `/settlements/*` Owner, Admin | yes | no | no |

Every destination keeps at least one module for every role, so there are always exactly four destinations. A deep
link to a hidden module redirects to the first visible module of the same destination. An unrecognised role sees only
the "any member" modules. Hiding is a usability aid; the API still enforces.

The role comes from `currentUserRoleProvider` in `lib/core/session/`. `UserRole` and that provider sit in `core/`
because every feature needs the role and features may not import each other's presentation. Until Auth Wiring is
approved and feeds it from the session, the role is null and every module is shown.

**Routes** (`lib/app/router/routes.dart`): every React path, plus one detail path per module whose API has a detail
GET, named after the API's id parameter. These detail paths are not in the prototype (it opens details in drawers), so
each module plan may confirm or drop its own.

| Module | Paths |
|---|---|
| clients | `/clients`, `/clients/:clientId` (React) |
| projects | `/projects`, `/projects/workspace`, `/projects/workspace/:tab`, `/projects/:projectId/workspace`, `/projects/:projectId/workspace/:tab` (React) |
| people | `/operations/people`, `/operations/people/:employeeId` |
| attendance | `/operations/attendance`, `/operations/attendance/:attendanceId` |
| materials | `/operations/materials`, `/operations/materials/:captureId` |
| fleet | `/operations/fleet`, `/operations/fleet/:vehicleId` |
| equipment | `/operations/equipment`, `/operations/equipment/:expenseId` |
| quotations | `/money/quotations`, `/money/quotations/:quotationId` |
| bills | `/money/bills`, `/money/bills/:billId` |
| advances | `/money/advances` (no detail GET in the API) |
| vendors | `/money/vendors`, `/money/vendors/:vendorId` |
| payroll | `/money/payroll`, `/money/payroll/:runId` |
| cashbook | `/money/cashbook` (no detail GET) |
| reports | `/money/reports` (no detail GET) |
| settlement | `/money/settlement`, `/money/settlement/:settlementId` |

**Routing pattern.** Each module has `lib/features/<feature>/presentation/<feature>_routes.dart` exposing
`List<RouteBase> <feature>Routes()`. `app_router.dart` puts each list in its destination's `StatefulShellBranch`. A
module agent edits only its own routes file: it swaps the placeholder builder for its page and may add query
parameters, but takes every path, segment and name from `AppRoutes`. It never edits `app_router.dart`, `routes.dart`
or `app_shell.dart`.

**Shell layout.**
- Compact: bottom `NavigationBar` (four destinations), top bar, then a horizontal module strip when the destination
  has more than one visible module.
- Medium: collapsed rail with labels, top bar, module strip.
- Expanded: extended rail with the brand above the destinations and the nested module list below them, as in the
  React desktop sidebar; top bar.
- Top bar: breadcrumb `Destination / Module title`, global search field (inline on medium and expanded, behind a
  search button on compact), theme toggle (light and dark, as the React toggle). Ctrl+K or ⌘K focuses search.
- Global search keeps its text in `globalSearchControllerProvider` (`lib/shared/search/`), which module list pages
  can combine with their own filter, as React's `ModulePage` does. It is shell-wide, so it is not put in the URL.

**Aliases and unknown paths.** `/` → `/projects/workspace`, `/operations` → `/operations/people`, `/money` →
`/money/bills`, as React. React sends unknown paths to the workspace; here they show a not-found page with a way back,
per `wiring.md` ("Not found ... with a way back").

### Files
- Change: `lib/app/router/routes.dart`, `app_router.dart`, `app_shell.dart`, `lib/shared/widgets/adaptive_scaffold.dart`
  (optional rail leading and trailing).
- Add: `lib/app/router/app_navigation.dart`, `shell_redirect.dart`, `not_found_page.dart`,
  `lib/app/router/shell/` (top bar, module navigation, search field, theme toggle), `lib/core/session/user_role.dart`,
  `current_user_role.dart`, `lib/shared/search/global_search_controller.dart`,
  `lib/shared/widgets/module_placeholder_page.dart`, 15 `<feature>_routes.dart`.
- Remove: `lib/features/home/`, `lib/features/settings/`.

### Tests
Navigation catalog (visibility per role, titles, module for path), redirect function, every module path renders under
the router, shell at 400, 800 and 1400 wide (bar, collapsed rail, extended rail with nested list), destination and
module navigation, role guard redirect, not-found page, search field and Ctrl+K, theme toggle.

### Dependencies
None new.

### Risks and open questions
- Detail paths beyond React's are derived from the API; module plans confirm them.
- The account menu is not mounted until Auth Wiring is approved, so there is no sign-out control yet.

## 2. Review

**Reviewed by:** Claude on 2026-11-11, re-reading the React sources and the API Access column. No subagent tool was
available in this session.

### Checklist
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented (detail paths flagged as API-derived)
- [x] Unspecified rules are questions, not guesses (role visibility uses the API, not the UX doc's gaps)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web
- [x] No demo data, demo copy or role switcher
- [x] Light and dark use tokens only

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| UX section 8 lists supervisor limits (no Fleet, no advances) that partly conflict with the API (advances GET is any member) | Medium | API is the source of truth; recorded in the visibility table |
| Role must be readable by every feature, but features cannot import auth presentation | Medium | `UserRole` and `currentUserRoleProvider` in `core/session/` |
| React's `*` redirect hides broken links | Low | Not-found page with a way back |
| Nav count badges ("8", "08", "05") are static in React and would be wrong once roles hide modules | Low | Omitted |

### Approval
**Approved:** the user's request on 2026-11-11, "complete the flutter web/desktop/tablet and mobile responsive cross
platform application ... complete it with all claude skills i added", covers building the shell. It has no auth or
token change.

### Foundation review (2026-11-11)
| Finding | Severity | Checked against code | What was done |
|---|---|---|---|
| With no session, `currentUserRole` is null and `AppModule.isVisibleTo(null)` returned `true`, so an anonymous visitor saw Owner/Administrator-only Payroll, Cashbook, Settlement and Fleet | High | Confirmed in `app_navigation.dart` | Fixed: `isVisibleTo` now treats `null` like `UserRole.unknown` (fails closed), so only modules every member can read are shown and `shellRedirect` moves deep links to role-gated modules to the first visible module. The sign-in guard and auth routes are still missing; they belong to Auth Wiring (see [../auth/03-wiring.md](../auth/03-wiring.md)), which awaits the user's explicit auth approval |

Files: `lib/app/router/app_navigation.dart`, `lib/core/session/current_user_role.dart` (doc comment). Tests:
`test/app/router/app_navigation_test.dart` (null-role expectations changed, one new test),
`test/app/router/shell_redirect_test.dart` (one new test, one case moved to Owner), `test/app/app_test.dart` (`_pumpApp`
now defaults to an Owner session, and one new test checks that the no-session shell hides Payroll, Cashbook and
Settlement).

Verification for this fix (2026-11-11):
| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 20s; wrote 9 outputs.` |
| Format | Pass: `Formatted 185 files (0 changed) in 0.40 seconds.` (the first run reformatted one test file) |
| `flutter analyze` | Pass: `No issues found! (ran in 3.7s)` |
| Architecture boundaries | Pass: `lib/core/error` imports no Flutter, Riverpod or Dio; the only `dart:io` hit in `lib/` is a doc comment in `platform_info.dart` |
| `flutter test` | Pass: `01:21 +1042: All tests passed!` |
| Web and Windows builds | Not run for this fix |

## 3. Execution

### Changes
- `lib/app/router/`: `routes.dart` (every path, child segment, name and `RouteParams`), `app_router.dart` (branch
  composition, redirect, not-found), `app_shell.dart`, new `app_navigation.dart`, `shell_redirect.dart`,
  `not_found_page.dart`, and `shell/` with `shell_top_bar.dart`, `module_navigation.dart`, `global_search_field.dart`,
  `theme_toggle_button.dart`.
- `lib/core/session/`: `user_role.dart`, `current_user_role.dart` (keepAlive notifier).
- `lib/shared/search/global_search_controller.dart`, `lib/shared/widgets/module_placeholder_page.dart`.
- `lib/shared/widgets/adaptive_scaffold.dart`: optional `railLeading` and `railTrailing`; the rail is `scrollable`.
- `lib/features/<feature>/presentation/<feature>_routes.dart` for all 15 modules.
- Removed `lib/features/home/` and `lib/features/settings/`. The theme control moved to the top bar toggle.
- Tests: `test/app/app_test.dart` (rewritten), `test/app/router/app_navigation_test.dart`,
  `test/app/router/shell_redirect_test.dart`, `test/core/session/current_user_role_test.dart`,
  `test/shared/search/global_search_controller_test.dart`, `test/shared/widgets/module_placeholder_page_test.dart`.

### Routing pattern for module agents
1. Your module's routes live in `lib/features/<feature>/presentation/<feature>_routes.dart`, a function
   `List<RouteBase> <feature>Routes()`. Edit only this file for routing.
2. Replace `ModulePlaceholderPage` with your page. Keep the list `GoRoute` at `AppRoutes.<module>` and nest children
   with the `AppRoutes.*Segment` constants, so the paths stay as listed in the Design table.
3. Read ids with `state.pathParameters[RouteParams.<id>]` and re-fetch on the page. Never pass entities in `extra`.
4. Navigate with `context.goNamed(AppRoutes.<name>, pathParameters: {...})`.
5. View-defining filters go in `state.uri.queryParameters`; no new path is needed for them.
6. Do not edit `app_router.dart`, `routes.dart` or `app_shell.dart`. If your module truly needs a new path (for
   example a create wizard), record it in your stage doc as a foundation change so it is added centrally.
7. Role-aware UI reads `currentUserRoleProvider` (`lib/core/session/`). Business-scoped providers must rebuild
   when the business changes; Auth Wiring will publish a business id provider for that.
8. Shell search text is `globalSearchControllerProvider` (`lib/shared/search/`). List pages may combine it with
   their own filter.

### Deviations from plan
1. The shell's `_destinations` became `static final` because a `for` element is not allowed in a const list.
2. Module chips do not auto-scroll the active chip into view as the prototype does. A user scrolls the strip. Recorded
   as a follow-up.

### Verification
| Check | Result |
|---|---|
| Format | Pass: `Formatted 150 files (0 changed)` |
| `flutter analyze` | Pass: `No issues found! (ran in 3.3s)` |
| Architecture boundaries | Pass: no Flutter, Riverpod or Dio in any `domain/`; no `dart:io` imports or `print(` in `lib/`; no `Dio(`, `SharedPreferences.getInstance(`, `FlutterSecureStorage(` or `Connectivity(` outside providers (the only grep hit was `checkConnectivity(`, a method call); no demo copy |
| `flutter test` | Pass: `00:42 +857: All tests passed!` (766 before this change) |
| `flutter build web` | Pass: `√ Built build\web` |
| `flutter build windows` | Not run: no plugin or platform change |
| iOS and macOS | Not verified: cannot build on Windows |
| Visual check | Not performed by eye; layout proven by tests at 320, 800 and 1400 wide at 1.0 and 2.0 text scale |

### Follow-ups
- The account menu is not mounted, so there is no sign-out control yet. It waits for Auth Wiring, which waits for
  the user's approval of F5 and the Auth Logic stage.
- No sign-in guard: until Auth Wiring, every route opens without a session. Since the 2026-11-11 foundation review
  the no-session shell shows only modules every member can read. Module screens are still placeholders, so no data
  is exposed, but no module may be wired to live data before the guard lands.
- Auto-scroll the active module chip into view.
- The detail paths derived from the API need each module's plan to confirm them.
