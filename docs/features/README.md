# WorkLedger port tracker

Port of the WorkLedger product into this Flutter app.

| Input | Location |
|---|---|
| UI source (React prototype, fake data) | `../workledger-operations` |
| UX spec | `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` |
| API source (ASP.NET Core 10) | `../HeavenArchitecture` |
| API contract | `../HeavenArchitecture/docs/api/` |

Process: `.agents/rules/workflow.md` (and preserved `.claude/rules/workflow.md`) and `/feature-workflow`. Stages: `/port-react-ui`,
`/port-dotnet-logic`, `/wire-feature`.

## Foundation
These gaps were found by reading the code on 2026-11-05. They are shared, so each one gets its own plan
and review before feature work depends on it. Status is copied from each linked doc.

| # | Item | Current state | Needed | Status |
|---|---|---|---|---|
| F1 | Error parsing | Built: `parseServerError` reads `{ error: { code, message, fields, traceId } }` into `ServerException` | Parse the error envelope into `ServerException` | [Verified](foundation/f1-f2-errors.md) |
| F2 | Failure types | Built: validation, business rule, forbidden, not found, conflict, invalid state and rate limited cases, mapped by `error.code`; 401 keeps the server message | Add cases, map by `error.code` | [Verified](foundation/f1-f2-errors.md) |
| F3 | Envelope | Built: `unwrapData`, `unwrapObject`, `unwrapPaged`, `Paged<T>`, `PageRequest`, `buildQueryParameters` | Shared unwrapping and a `Paged<T>` type | [Verified](foundation/f3-envelope-paging.md) |
| F4 | Base URL | Built: validated at startup; dev defaults to `http://localhost:5020/api/v1`; staging and prod must pass it. Platform cleartext and entitlement steps are follow-ups | Documented config | [Verified](foundation/f4-base-url.md) |
| F5 | Auth | Built 2026-11-19: `TokenStore` (web: refresh token in per-tab `sessionStorage`, access token in memory; native: secure storage), `AuthInterceptor` (bearer, single-flight refresh on 401 with rotation, no refresh for anonymous `/auth` endpoints, one retry), `refreshDio` without the interceptor, `SessionExpiry`. Session provider is the auth feature's `SessionController`. No live API check yet | Auth interceptor, single-flight refresh, secure token storage, session provider | [Verified (2026-11-19)](foundation/f5-auth.md) |
| F6 | Request headers | Built: `ApiRequestOptions` (headers, `IdempotencyKey`) on every `ApiClient` method; `idempotencyKeyGeneratorProvider` | Cross-cutting headers and idempotency keys | [Verified](foundation/f6-f7-request-options-uploads.md) |
| F7 | Uploads | Built: `ApiClient.postMultipart` with `MultipartBody` and `UploadFile` from bytes. File picking as bytes added by F14 (2026-11-20) | Multipart abstraction that works from bytes, for web | [Verified](foundation/f6-f7-request-options-uploads.md) |
| F8 | Money and dates | Built: `decimal` 3.2.6; decimal, date-only and UTC converters; money and date formatters | Decimal and date-only converters and formatters | [Verified](foundation/f8-money-dates.md) |
| F9 | Theme | Built | WorkLedger `ColorScheme`s, `AppTokens`, fonts, Lucide icons | [Verified](foundation/f9-theme.md) |
| F10 | Shared widgets | Built. Visual fidelity check still to do | `PageHeader`, `MetricGrid`, `StatusBadge`, `Callout`, records table, form and state widgets | [Verified](foundation/f10-shared-widgets.md) |
| F11 | Shell | Built: four destinations and 15 nested modules in the prototype's order (`app_navigation.dart`), role visibility. As of 2026-11-18 every module route mounts its real page; no `ModulePlaceholderPage` remains in `lib/` or `test/`. Account menu and sign-in guard added by Auth Wiring on 2026-11-19 | Four destinations and nested navigation | [Verified](foundation/f11-shell.md) |
| F12 | Module UI kit | Built: `ModuleListScaffold<T>`, `RecordFormDialog`, `ConfirmActionDialog`, `RecordDetailScaffold<T>`, `WorkspaceScaffold`, URL handoff with a return link, `AsyncValueView`. Visual fidelity check still to do | Typed list, form, detail, workspace and handoff pieces | [Verified](foundation/f12-module-kit.md) |
| F13 | Cross-module refresh | Built 2026-11-18: core `LedgerRevision` signal. Money and ledger writers bump it after the server confirms; ledger-derived reads in projects, clients, cashbook, advances, vendors, settlement, reports, quotations, people, fleet and equipment watch it. Fixes payroll R2 | One signal so a write in one module refreshes the others | [Verified (2026-11-18)](foundation/f13-ledger-revision.md) |
| F14 | Files and links | Built 2026-11-20: `file_picker` 13.4.0 and `url_launcher` 6.3.2 (both six-platform) behind `FilePickerService`, `FileSaver`, `ExternalLinkLauncher` and `FileDownloader` (authenticated PDF download over the new `ApiClient.getBytes`, then save). Fakes in `test/helpers/file_fakes.dart`. Adopted across files, projects, materials, bills, quotations, payroll, settlement, reports, fleet and equipment (`Open link` / `Open attachment` / file viewer); macOS entitlements still to add | Pick files as bytes, save PDFs, open export and share links | [Verified (2026-11-20)](foundation/f14-files-links.md) |
| F15 | Architecture cleanup | Built 2026-11-21: no feature imports another feature's data, presentation or di; clients, settlement and bills reach projects/materials through repository interfaces bound in `lib/app/di/feature_bindings.dart`. Shared helpers moved to `core/json`, `core/providers/retry_policy.dart`, `shared/state`, `shared/projects`, `shared/bills`, `shared/widgets/load_notice.dart`. Query keys in `routes.dart`; `returned` markers gone | Clean Architecture boundaries | [Verified (2026-11-21)](foundation/f15-architecture-cleanup.md) |

Order: F1 to F4 and F8 unblock logic. F5 unblocks anything live. F9 to F11 unblock UI.

### Whole-app checks (2026-11-18)
| Check | Result |
|---|---|
| `C:\flutter\bin\dart.bat run build_runner build --force-jit` | `Built with build_runner/jit in 46s; wrote 58 outputs.` |
| `C:\flutter\bin\dart.bat format lib test` | `Formatted 1526 files (0 changed) in 5.88 seconds.` |
| `flutter analyze` | `No issues found! (ran in 28.9s)` |
| `flutter test` | `03:16 +3061: All tests passed!` |
| `flutter build web` | `√ Built build\web` (Wasm dry run succeeded) |
| `flutter build windows` | `√ Built build\windows\x64\runner\Release\heavens_architecture.exe` |
| `flutter build apk --debug` | `√ Built build\app\outputs\flutter-apk\app-debug.apk` (Android SDK 35 present; `flutter doctor` reports some licenses not accepted) |
| iOS, macOS | Not verified: no Xcode on this Windows machine |
| Linux | Not built on this machine |
| Live API, visual fidelity against the prototype | Not done (a live check needs F5) |

## Modules
Status is copied from each module's stage docs. "Scoped" means the stage's own checks covered that feature's paths.
All features were then checked together on 2026-11-18 (table above).

| Module | React key | API feature(s) | Flutter feature | UI | Logic | Wiring |
|---|---|---|---|---|---|---|
| Auth | none | `Auth` | `auth` | [Verified](auth/01-ui.md) | [Verified 2026-11-19 (Google sign-in not ported)](auth/02-logic.md) | [Verified 2026-11-19](auth/03-wiring.md) |
| Clients | `clients` | `Clients` | `clients` | [Verified (scoped)](clients/01-ui.md) | [Verified (scoped)](clients/02-logic.md) | [Verified (scoped)](clients/03-wiring.md) |
| Projects | `projects` | `Projects` | `projects` | [Verified 2026-11-14](projects/01-ui.md) | [Verified 2026-11-14](projects/02-logic.md) | [Verified 2026-11-14](projects/03-wiring.md) |
| People & crew | `people` | `Employees` | `people` | [Verified 2026-11-12](people/01-ui.md) | [Verified 2026-11-12](people/02-logic.md) | [Verified 2026-11-12](people/03-wiring.md) |
| Attendance | `attendance` | `Attendance` | `attendance` | [Verified 2026-11-12](attendance/01-ui.md) | [Verified 2026-11-12](attendance/02-logic.md) | [Verified 2026-11-12](attendance/03-wiring.md) |
| Materials & bills | `materials` | `Captures`, `MaterialBills` | `materials` | [Verified 2026-11-14](materials/01-ui.md) | [Verified 2026-11-14; money use cases built, not offered](materials/02-logic.md) | [Verified 2026-11-14; post, void posted, returns and capture confirm not offered (awaiting approval)](materials/03-wiring.md) |
| Fleet & vehicles | `fleet` | `Vehicles` | `fleet` | [Verified 2026-11-14](fleet/01-ui.md) | [Verified 2026-11-14](fleet/02-logic.md) | [Verified 2026-11-14](fleet/03-wiring.md) |
| Equipment & overheads | `equipment` | `AssetsAndExpenses` | `equipment` | [Verified 2026-11-14](equipment/01-ui.md) | [Verified 2026-11-14](equipment/02-logic.md) | [Verified 2026-11-14](equipment/03-wiring.md) |
| Quotations | `quotations` | `Quotations` | `quotations` | [Verified 2026-11-12](quotations/01-ui.md) | [Verified 2026-11-12](quotations/02-logic.md) | [Verified 2026-11-12](quotations/03-wiring.md) |
| Bills review | `bills` | `MaterialBills` | `bills` | [Verified 2026-11-14](bills/01-ui.md) | [Verified 2026-11-14 (reuses materials logic)](bills/02-logic.md) | [Verified 2026-11-14; posting, returns and void posted not offered (awaiting approval)](bills/03-wiring.md) |
| Advances | `advances` | `Projects` and `Employees` routes | `advances` | [Blocked: checks pass, awaiting money approval](advances/01-ui.md) | [Blocked: checks pass, awaiting money approval](advances/02-logic.md) | [Blocked: checks pass, awaiting money approval](advances/03-wiring.md) |
| Vendors | `vendors` | `Vendors` | `vendors` | [Partial: built scope verified 2026-11-14; record payment and opening balance not built](vendors/01-ui.md) | [Partial (same)](vendors/02-logic.md) | [Partial (same)](vendors/03-wiring.md) |
| Payroll | `payroll` | `Payroll` | `payroll` | [Verified 2026-11-16](payroll/01-ui.md) | [Verified 2026-11-16; money approval Q1 still open](payroll/02-logic.md) | [Verified 2026-11-16; R2 fixed by F13 on 2026-11-18](payroll/03-wiring.md) |
| Cashbook | `cashbook` | `Cashbook` | `cashbook` | [Verified 2026-11-14 (scoped)](cashbook/01-ui.md) | [Verified 2026-11-16 (scoped)](cashbook/02-logic.md) | [Verified 2026-11-16 (scoped)](cashbook/03-wiring.md) |
| Reports | `reports` | `Reports`, `Exports` | `reports` | [Verified 2026-11-17](reports/01-ui.md) | [Verified 2026-11-17](reports/02-logic.md) | [Verified 2026-11-17](reports/03-wiring.md) |
| Settlement | `settlement` | `Settlements` | `settlement` | [Verified 2026-11-14 (scoped)](settlement/01-ui.md) | [Verified 2026-11-16 (scoped)](settlement/02-logic.md) | [Verified 2026-11-16 (scoped)](settlement/03-wiring.md) |

`BusinessSettings`, `Audit` and `Files` also exist in the API and have no module of their own in the
prototype. Decide where they belong when a plan needs them.

Navigation: every module above is a nested destination in `lib/app/router/app_navigation.dart`, in the prototype's
order (`src/app/navigation.ts`), under Clients, Projects, Operations or Money. With no session, role visibility hides
the role-gated modules (people and attendance need site work; fleet, payroll, cashbook and settlement need
Owner/Admin) until the session sets a role (Auth Wiring, built 2026-11-19).

## Open questions
Collected from every stage doc and lane result on 2026-11-18. None is answered yet. Duplicates are merged.

### A. Approval and app-wide decisions (user)
1. ~~**Auth (F5) web token policy.**~~ Answered by the user on 2026-11-19: access token in memory, refresh token in
   per-tab `sessionStorage` on web; secure OS storage elsewhere. Built ([f5-auth.md](foundation/f5-auth.md)).
   New API-owner question: Google sign-in needs a server-side one-time-code exchange to work on native platforms
   ([auth/02-logic.md](auth/02-logic.md)).
2. **Money approval in your own words.** Your memory note of 2026-11-11 records a pre-approval "including money,
   ledger, auth and token changes". Cashbook and settlement executed on it. Advances, materials/bills, vendors and
   payroll held their money stages because this run's only message was "continue". Please confirm for: advances
   (record receipt, pay and cancel employee advance; built, docs say Blocked), materials/bills (post with confirmed
   net, void posted, returns, capture confirm; use cases built, not offered), vendors (record payment, opening
   balance; not built), payroll (generate, approve, mark paid, cancel; built) and quotation approval (posts project
   credit; built).
3. **File packages.** May six-platform packages be added to `pubspec.yaml` for a file picker (bill capture from photo
   or PDF, attachments, plan uploads, fleet and equipment attachments) and a URL launcher or file save (report and
   payroll PDFs, settlement certificate, quotation PDF, bill source files)? Today links are copied instead.
   **Answered by user on 2026-11-19 (direct answer): yes, behind core interfaces.** Services built in F14
   ([f14-files-links.md](foundation/f14-files-links.md)) and adopted across files, projects, materials, bills, quotations, payroll, settlement, reports, fleet and equipment.
4. **Public download links.** Export and share links come back as server-relative paths and are made absolute with
   the configured API base URL. Is that right if the API is served from a different public host?

### B. Product and API gaps (product or API owner)
1. Clients: no remaining-credit or owned-projects totals; no "On hold" status; no primary-contact field; search does
   not cover email although the UX spec says it does; no unarchive endpoint.
2. Projects and advances: the projects list is flat (UX 4.2 wants grouping by client); no business-wide receipts or
   advances register; no list-level approved credit or needs-review metrics; employee advance has no Method or
   Reference; client receipts have no void or reversal endpoint; receipt rule for archived projects (UX 4.10) is
   unspecified.
3. People: no employee code (the prototype shows "WL-014"); role is free text while the prototype has a fixed list;
   "Attendance today" and "Weekly payroll" metrics need a summary endpoint.
4. People and attendance: archiving an employee (`DELETE /employees/{id}`) hides their attendance through the global
   `IsDeleted` filter on the required Employee join, contradicting the `DeleteAsync` comment. Is that intended?
   Payroll deductions join the same way and were not checked.
5. Attendance: "Needs review" is undefined; weekly matrix shape; split allocation across projects (the API takes one
   projectId); correction history needs a reason field (`/audit` is Owner/Admin only); quick-entry screen for
   `POST /attendance/bulk` is not designed; should "today" follow the business time zone?
6. Materials and bills: the API lets a Site Supervisor review a draft bill, but UX 4.9 says supervisors have no review
   authority; header money totals need an aggregate endpoint; there is no reviewer assignment ("review next" uses
   server order); which module confirms expense captures (needs a cash account choice); should the project be locked
   when "Add bill" comes from a workspace?
7. Fleet and equipment: no driver field on entries; vehicles cannot be archived (only Inactive or Sold); no "Entries"
   count; the UX review and approval of project-allocated expenses has no API state; no month-to-date overhead or
   "Needs review" source; void only, no archive. The void dialogs require a reason the API does not take: confirm.
8. Quotations: no `GET /quotations` across projects; approver name not available (only an id); approval thresholds
   undecided (UX 8); "Approved this month" is shown as "Approved in force"; no return-to-draft endpoint; phase archive
   has no field.
9. Vendors: no "On hold" status; no business-wide current payable or payments this month; project attribution and
   paying account for a payment; no category catalogue; no restore after archive.
10. Payroll: the API pays each employee line separately while the UX describes one payout; default for a new
    deduction's `isApproved`; multi-employee generate.
11. Cashbook: no void or reversal for manual entries or transfers; reconciliation stores only a flag (no statement
    balance, variance or notes); no Party, Reference or Method fields; `GET /cashbook` is not paged; source drill-down
    exists only for projects.
12. Settlement: no review, approve or return state (only Draft, Finalized, Superseded); list counts need an endpoint;
    the certificate PDF needs a file package (A3).
13. Reports: five UX report families have no endpoint (quotations/variations, material purchases/returns,
    attendance, expenses/assets, receivables); confirm the `{token}` in the share URL example is only redacted.

## Follow-ups not done in the 2026-11-18 integration step
- ~~Architecture deviations, query keys into `routes.dart`, `returned` markers.~~ Done in F15 (2026-11-21,
  [f15-architecture-cleanup.md](foundation/f15-architecture-cleanup.md)). Per-feature `Either` unwrap helpers remain
  (optional consolidation).
- ~~Cross-module links: project workspace to `/money/quotations?projectId=` and to the pre-filtered project statement in reports; attendance to the payroll week; vendors, payroll and advances to the matching cashbook movement.~~ Wired across project workspace, quotations, reports, attendance (`Review payroll`), vendors (`View in cashbook`), payroll (`View cashbook`), advances (`Open cashbook`), bill/capture source files, fleet/equipment attachments, and cashbook optional project link.
- Searchable pickers where only the first 200 employees or projects load (attendance, payroll, reports, fleet).
- ~~Add an import-boundary check to `/verify`.~~ Done (`.agents/skills/verify/check_boundaries.ps1`).
- Live API checks as Owner and Site Supervisor (F5 is now built), and side-by-side visual checks against the prototype.
