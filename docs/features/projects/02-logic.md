# Projects: Logic

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed domain and data layers for every Projects endpoint the module's screens use, with the API's validation
mirrored only for fast feedback and every figure (balance, ledger, settlement) read from the server.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles), §3 (envelope, errors, idempotency), §4 (project
  ledger), §6.1 Business (`/business/members`), §6.2 Clients and Projects, §6.3 Material Bills (list filter).
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Projects/ProjectContracts.cs`: `ProjectDto`,
  `ProjectBalanceDto`, `ProjectAttachmentDto`, `ProjectDetailDto`, `ProjectRequest`, `ProjectListQuery`,
  `ProjectLedgerEntryDto`, `ProjectLedgerDto`, `ReopenProjectRequest`, `AssignmentRequest`, `AssignmentDto`,
  `ProjectRequestValidator`, `ReopenProjectRequestValidator`, `AssignmentRequestValidator`.
- `.../Features/Projects/ProjectService.cs`: `CreateAsync` (archived client → `InvalidStateException`),
  `UpdateAsync` (closed → `ProjectClosedException`), `LedgerAsync` (from > to → `ValidationException`),
  `AssignAsync` (repeat → `ConflictException.Duplicate`), `ReopenAsync` (not closed → `InvalidStateException`),
  total-area override (non-manager → `ForbiddenException`).
- `.../Features/Quotations/QuotationContracts.cs` (`QuotationSummaryDto`), `.../Settlements/SettlementContracts.cs`
  (`SettlementDto`), `.../BusinessSettings/BusinessService.cs` (`MemberDto`), `.../Clients` (`ClientDto`).

### Scope
| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `/projects` | any member | `ProjectListQuery` | paged `ProjectDto` | n/a | 401 | `ListProjects` |
| GET `/projects/{id}` | any member | | `ProjectDetailDto` | n/a | 404 | `GetProject` |
| POST `/clients/{id}/projects` | Owner, Admin | `ProjectRequest` | `ProjectDto` | no | 400, 403, 404, 409 `INVALID_STATE` | `CreateProject` |
| PUT `/projects/{id}` | Owner, Admin | `ProjectRequest` | `ProjectDto` | no | 400, 403, 404, 409 `PROJECT_CLOSED` | `UpdateProject` |
| POST `/projects/{id}/reopen` | Owner | `ReopenProjectRequest` | `ProjectDto` | no | 400, 403, 404, 409 `INVALID_STATE` | `ReopenProject` |
| GET `/projects/{id}/ledger` | any member | `?from&to` | `ProjectLedgerDto` | n/a | 400, 404 | `GetProjectLedger` |
| GET `/projects/{id}/quotations` | any member | | `QuotationSummaryDto[]` | n/a | 404 | `ListProjectQuotations` |
| GET `/material-bills?projectId=` | any member | paging | paged bill rows | n/a | 404 | `ListProjectBills` |
| GET `/projects/{id}/settlements` | Owner, Admin | | `SettlementDto[]` | n/a | 403, 404 | `ListProjectSettlements` |
| GET `/projects/{id}/settlement-preview` | Owner, Admin | | `SettlementDto` | n/a | 403, 404 | `GetSettlementPreview` |
| GET `/projects/{id}/assignments` | any member | | `AssignmentDto[]` | n/a | 404 | `ListProjectAssignments` |
| POST `/projects/{id}/assignments` | Owner, Admin | `AssignmentRequest` | `AssignmentDto` | no | 403, 404, 409 `DUPLICATE_RECORD` | `AssignProjectMember` |
| DELETE `/projects/{id}/assignments/{userId}` | Owner, Admin | | none | no | 403, 404 | `UnassignProjectMember` |
| GET `/business/members` | Owner, Admin | | `MemberDto[]` | n/a | 403 | `ListBusinessMembers` |
| GET `/clients` | any member | paging, search | paged `ClientDto` | n/a | 401 | `ListClientOptions` |

- Out of scope: `POST /projects/{id}/attachments` (needs a file picker; follow-up), `GET /projects/{id}/attachments`
  (the detail already carries attachments), `POST /projects/{id}/advances` and `GET .../advances` (Advances
  feature), `POST .../quotations` and `POST .../settlements` (Quotations and Settlement features).

### Design
- Entities (freezed, pure Dart): `Project`, `ProjectDetail`, `ProjectBalance`, `ProjectAttachment`, `ProjectFile`,
  `ProjectLedger`, `ProjectLedgerEntry`, `ProjectQuotation`, `ProjectBill`, `ProjectSettlement`,
  `ProjectAssignment`, `BusinessMember`, `ClientOption`, `ProjectListQuery`, `ProjectDraft`.
- Enums with `unknown`: `ProjectCategory`, `ProjectStatus`, `ProjectAttachmentType`, `LedgerDirection`,
  `ProjectLedgerKind`, `MemberRole`, `QuotationKind`, `QuotationStatus`, `MaterialBillStatus`, `SettlementStatus`,
  `SettlementDirection`.
- Repositories split by client (ISP): `ProjectsRepository` (records), `ProjectWorkspaceRepository` (read-only
  workspace tabs), `ProjectAccessRepository` (assignments).
- Money and areas are `Decimal`, read from `num` through `decimalFromJson`; dates through `DateOnly`; `*Utc` stay
  UTC. Paging through `Paged<T>` and `unwrapPaged`.
- Rules: server only (balance, ledger, settlement, area total, closed state). Mirrored validation: name required
  and ≤ 200, site ≤ 500, place/designer/contractor ≤ 200, notes ≤ 2000, end ≥ start (server decides), reopen
  reason required ≤ 500, status never Closed. No idempotent endpoint here.

Status transitions shown as UI actions:
| From | Action | To | Role |
|---|---|---|---|
| Planned/Active/OnHold | Edit status | Planned/Active/OnHold | Owner, Admin |
| any open | Finalize settlement (Settlement module) | Closed | Owner, Admin |
| Closed | Reopen with reason | Active (server) | Owner |

### Files
`lib/features/projects/domain/**`, `lib/features/projects/data/**`,
`lib/features/projects/presentation/providers/projects_providers.dart`.

### Tests
Use case delegation (15), model parse/round-trip/unknown enum/`118` and `200000.0`, request JSON, data source paths,
query parameters and bodies, repository error-code mapping (404, 400 with fields, 403, 409 `INVALID_STATE`,
`PROJECT_CLOSED`, `DUPLICATE_RECORD`, 429, network).

### Dependencies
F1–F4, F8 (Verified). F5 Auth is not built, so nothing here was run against a live API.

### Risks and open questions
- Models are hand-written `final class` wrappers with `fromJson`/`toJson`/`toEntity()` over strict typed reads
  (`json_read.dart`) rather than `@freezed` + `json_serializable`. They meet the contract (malformed → 
  `ServerException`, unknown enum → `unknown`) and are tested; recorded as a deviation from the template.
- `GET /material-bills` row shape is read for the fields the workspace shows only; the Bills feature owns the full
  record.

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

Logic:
- [x] Types match `openapi.json` / the C# records (checked against `ProjectContracts.cs`)
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented
- [x] Each error code the endpoints can return is handled (through `guard` and the shared mapper)
- [x] Idempotent writes identified from `endpoints.md` (none in this scope)
- [x] Any ported calculator has C#-generated parity values (no calculator ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Not checked against `api-examples.json` in this run | Medium | Fixtures follow the C# records; live check recorded as not done |
| Hand-written models instead of freezed/json_serializable | Low | Recorded deviation; covered by tests |
| `includeArchived` is only sent when true | Low | Matches the server default |

### Approval
**Pre-approved:** per the orchestrating workflow's task text, "pre-approved by user on 2026-11-11 (incl.
money/auth)". The user's own message for this run was "continue". No money is moved by this stage.

## 3. Execution

### Changes
- Domain: `entities/project.dart`, `project_detail.dart`, `project_ledger.dart`, `project_records.dart`,
  `project_access.dart`, `project_queries.dart`, `project_enums.dart`; `repositories/projects_repository.dart`,
  `project_workspace_repository.dart`, `project_access_repository.dart`; 15 use cases plus
  `project_member_params.dart`.
- Data: `models/json_read.dart`, `project_model.dart`, `project_detail_model.dart`, `project_ledger_model.dart`,
  `project_records_model.dart`, `project_access_model.dart`, `project_request_model.dart`;
  `datasources/projects_remote_data_source.dart`; three repository impls.
- Providers: `presentation/providers/projects_providers.dart`.
- Tests: `test/features/projects/domain/usecases/*` (15), `data/models/*` (6), `data/datasources/*`,
  `data/repositories/*` (3), `fixtures/projects_fixtures.dart`, `helpers/projects_mocks.dart`.

### Deviations from plan
- Models are hand-written (see Risks).

### Verification
Run on 2026-11-14 by the verify step (Flutter 3.38.7, Dart 3.10.7 via `C:\flutter\bin\dart.bat`), from
`C:\Users\yasir\projects\heavens_architecture`.

```
> C:\flutter\bin\dart.bat run build_runner build --force-jit
  24s riverpod_generator on 1127 inputs: 1049 skipped, 11 same, 67 no-op; spent 15s analyzing, 5s resolving, 4s reading
  0s freezed on 1127 inputs: 1049 skipped, 78 no-op
  4s json_serializable on 2254 inputs: 2126 skipped, 128 no-op; spent 2s analyzing
  1s source_gen:combining_builder on 2254 inputs: 2243 skipped, 11 same; spent 1s tracking
  Built with build_runner/jit in 55s; wrote 22 outputs.
```

```
> C:\flutter\bin\dart.bat format lib/features/projects lib/features/advances test/features/projects test/features/advances
Formatted 166 files (0 changed) in 0.75 seconds.

> flutter analyze lib/features/projects test/features/projects
Analyzing 2 items...
No issues found!

> flutter test test/features/projects
00:41 +126: All tests passed!
```

| Check | Result |
|---|---|
| Codegen | Pass (output above) |
| Format | Pass (0 files changed) |
| `flutter analyze` (this feature's lib and test paths) | Pass: `No issues found!` |
| Architecture boundaries (grep: Flutter/Riverpod/Dio in domain, `/data/` in pages and widgets, `dart:io`, `print(`, direct `Dio(`/`SharedPreferences.getInstance(`/`FlutterSecureStorage(`/`Connectivity(`, relative imports) | Pass: no matches in `lib/features/projects` |
| `flutter test test/features/projects` | Pass: 126 tests |
| Whole-app `flutter analyze` / `flutter test` | Not run: other features are being built concurrently. `test/app/app_test.dart` currently fails (+15 -43), mostly because it expects `ModulePlaceholderPage` on module routes that now have real pages (this feature's included); owned by the foundation (follow-up) |
| `flutter build web` / `flutter build windows` | Not run: no platform folder or `pubspec.yaml` change in this feature |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API check | Not done: Auth (F5) is not built |


### Follow-ups
- `POST /projects/{id}/attachments` once a file picker is approved.
- Check fixtures against `docs/api/api-examples.json`.
