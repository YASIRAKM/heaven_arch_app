# Clients: Logic

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Typed, tested domain and data layers for every Clients endpoint the Clients module uses: list, read, create, edit,
delete-or-archive a client, list a client's owned projects and create a project under a client.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §2 (roles, `Access` values), §3 (envelopes, error codes, paging,
  idempotency), §6.2 "Clients — `/clients`".
- `../HeavenArchitecture/docs/api/openapi.json`: `ClientRequest`, `ProjectRequest`, `ProjectCategory`
  (`NewBuilding`, `Renovation`, `Alteration`), `ProjectStatus` (`Planned`, `Active`, `OnHold`, `Closed`).
  `ClientDto` and `ProjectDto` are not in the schema list (responses are `IActionResult`), so their shape comes from
  the C# records and `api-examples.json`.
- `../HeavenArchitecture/docs/api/api-examples.json`: `POST /api/v1/clients`, `GET /api/v1/clients`,
  `GET /api/v1/clients/{clientId}`, `PUT /api/v1/clients/{clientId}`, `DELETE /api/v1/clients/{clientId}`
  (`{ deleted: false, archived: true }`), `GET` and `POST /api/v1/clients/{clientId}/projects`.
- `src/HeavenArchitecture.Application/Features/Clients/ClientContracts.cs`: `ClientDto`, `ClientRequest`,
  `ClientListQuery` (`search`, `includeArchived` + paging), `ClientRequestValidator`, `ClientMapper.Apply` (trims,
  lower-cases email, blank email becomes null).
- `src/HeavenArchitecture.Application/Features/Clients/ClientService.cs`: list filters (non-archived by default; search
  on name, place, phone; Site Supervisor and Viewer see only clients with an assigned project), `GetAsync`
  (`NotFoundException` when not visible), `UpdateAsync` (`InvalidStateException` "An archived client cannot be
  edited."), `DeleteAsync` (archives when any project exists, else deletes).
- `src/HeavenArchitecture.Api/Controllers/ClientsController.cs`: routes and policies (`ManageOperations` on POST, PUT,
  DELETE and POST projects).
- `src/HeavenArchitecture.Application/Features/Projects/ProjectContracts.cs`: `ProjectDto`, `ProjectRequest`,
  `ProjectListQuery` (`status`, `place`, `search`, `includeArchived`), `ProjectRequestValidator`.
- `src/HeavenArchitecture.Application/Features/Projects/ProjectService.cs`: `ListForClientAsync` (`NotFound` for an
  unknown client), `CreateAsync` (`InvalidStateException` "Projects cannot be added to an archived client."),
  `Apply` (total area = ground + first unless `totalSqftOverride` differs; override needs full access, else
  `ForbiddenException`).
- `src/HeavenArchitecture.Domain/Enums/Enums.cs`: `ProjectCategory`, `ProjectStatus`.
- This repo: `lib/core/network/` (`ApiClient`, `unwrapObject`, `unwrapPaged`, `buildQueryParameters`),
  `lib/core/usecase/` (`Paged`, `PageRequest`, `UseCase`), `lib/core/error/` (`guard`, `Failure`),
  `lib/core/json/` (`DecimalConverter`, `NullableDecimalConverter`, `NullableDateOnlyConverter`,
  `UtcDateTimeConverter`, `NullableUtcDateTimeConverter`), foundation docs F1 to F8.

### Scope
- In scope: the seven endpoints below, entities, enums, request and response models, remote data source, repository,
  use cases, provider wiring for them, unit tests.
- Out of scope: project detail, edit, ledger, attachments, assignments, advances (Projects module); any credit or
  balance roll-up (no Clients endpoint returns one).

### Design

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|
| GET `clients` | any member | `?search&includeArchived&page&pageSize` | `Paged<ClientDto>` | n/a | 401, 429 | `GetClients` |
| POST `clients` | Owner, Admin | `ClientRequest` | `ClientDto` (201) | No | `VALIDATION_ERROR`, `FORBIDDEN` | `CreateClient` |
| GET `clients/{id}` | any member | | `ClientDto` | n/a | `NOT_FOUND` | `GetClient` |
| PUT `clients/{id}` | Owner, Admin | `ClientRequest` | `ClientDto` | No | `VALIDATION_ERROR`, `INVALID_STATE`, `NOT_FOUND`, `FORBIDDEN` | `UpdateClient` |
| DELETE `clients/{id}` | Owner, Admin | | `{ deleted, archived }` | No | `NOT_FOUND`, `FORBIDDEN` | `RemoveClient` |
| GET `clients/{id}/projects` | any member | `?status&place&search&includeArchived&page&pageSize` | `Paged<ProjectDto>` | n/a | `NOT_FOUND` | `GetClientProjects` |
| POST `clients/{id}/projects` | Owner, Admin | `ProjectRequest` | `ProjectDto` (201) | No | `VALIDATION_ERROR`, `INVALID_STATE`, `NOT_FOUND`, `FORBIDDEN` | `CreateClientProject` |

Every call can also return `UNAUTHENTICATED`, `RATE_LIMITED`, `INTERNAL_ERROR` or a network failure; `guard()` maps
them all. None of these endpoints is marked idempotent and none moves money, so no `Idempotency-Key` is sent.

**Entities** (domain, freezed, pure Dart)
- `Client`: `id`, `name`, `place?`, `phone?`, `email?`, `notes?`, `isArchived`, `projectCount`, `createdAtUtc`,
  `updatedAtUtc`.
- `OwnedProject` (the `ProjectDto` as the Clients module sees it): `id`, `clientId`, `clientName`, `name`,
  `category`, `siteAddress?`, `place?`, `groundFloorSqft`, `firstFloorSqft`, `totalSqft` (all `Decimal`),
  `totalSqftOverridden`, `designerName?`, `contractorName?`, `status`, `startDate?`, `endDate?` (date only),
  `notes?`, `closedAtUtc?`, `isArchived`, `createdAtUtc`, `updatedAtUtc`. Named `OwnedProject` so it does not clash
  with the Projects feature's own `Project` later; the Projects domain does not exist yet, so it is defined here.
- Enums `OwnedProjectCategory { newBuilding, renovation, alteration, unknown }`,
  `OwnedProjectStatus { planned, active, onHold, closed, unknown }`.
- `ClientRemoval { deleted, archived }` from `{ deleted, archived }`.
- Inputs: `ClientInput` (`name`, `place?`, `phone?`, `email?`, `notes?`), `OwnedProjectInput` (every
  `ProjectRequest` field; area values `Decimal`, `totalSqftOverride` nullable, dates date-only).
- Queries: `ClientsQuery` (`PageRequest page`, `includeArchived`), `ClientProjectsQuery` (`clientId`,
  `PageRequest page`, `includeArchived`).

**Repository** `ClientsRepository` (one interface; seven methods, all `FutureEither`). A read/write split was
considered; every consumer is in this feature and the list is small, so one interface is kept.

**Data**
- Models: `ClientModel`, `OwnedProjectModel`, `ClientRemovalModel` (freezed + `fromJson` + `toEntity()`),
  `ClientRequestModel` and `OwnedProjectRequestModel` (`final class` + `toJson()`, nulls included, built from the
  domain inputs). Enum wire values through explicit `JsonConverter`s in `data/` (PascalCase, unknown fallback), so the
  domain enums stay annotation-free.
- `ClientsRemoteDataSource` + `Impl` over `ApiClient`, paths relative to the `/api/v1/` base (`clients`,
  `clients/$id`, `clients/$id/projects`), envelopes through `unwrapObject` / `unwrapPaged`.
- `ClientsRepositoryImpl` wraps every call in `guard()`.

**Rules**
| Rule | Where | Classification |
|---|---|---|
| Name required, ≤ 200; place ≤ 200; phone ≤ 50; email format and ≤ 256 when supplied; notes ≤ 2000 | `ClientRequestValidator` | Mirrored in the form (required, `maxLength`, email kind); server decides |
| Archived client cannot be edited | `ClientService.UpdateAsync` | Server only; UI hides Edit for archived clients and handles `INVALID_STATE` |
| Delete archives when project history exists | `ClientService.DeleteAsync` | Server only; result returned as `ClientRemoval` |
| Projects cannot be added to an archived client | `ProjectService.CreateAsync` | Server only; UI disables Add project |
| Project name required ≤ 200, site ≤ 500, place ≤ 200, floors 0..1,000,000, override 0..2,000,000, designer and contractor ≤ 200, end ≥ start, notes ≤ 2000, status not Closed | `ProjectRequestValidator` | Required, `maxLength`, non-negative mirrored; Closed is not offered; ranges and end ≥ start server only |
| Total area = ground + first unless overridden | `ProjectService.Apply`, `AreaCalculator` | Server only. No preview is computed; the form says blank uses the floor sum |
| Visibility of clients for Site Supervisor / Viewer | `ClientService` | Server only; 404 shown as "not found or no access" |

**Status transitions**
| From | Action | To | Role |
|---|---|---|---|
| Client (active) | Edit | Client (active) | Owner, Admin |
| Client (active, no projects ever) | Remove | Deleted | Owner, Admin |
| Client (active, has project history) | Remove | Archived | Owner, Admin |
| Client (archived) | any write | `INVALID_STATE` (edit, add project) | none |

### Files
- Domain: `lib/features/clients/domain/entities/{client,client_input,client_removal,clients_query,owned_project,owned_project_enums,owned_project_input}.dart`,
  `domain/repositories/clients_repository.dart`,
  `domain/usecases/{get_clients,get_client,create_client,update_client,remove_client,get_client_projects,create_client_project}.dart`.
- Data: `data/models/{client_model,owned_project_model,client_removal_model,client_request_model,owned_project_request_model,owned_project_enum_converters}.dart`,
  `data/datasources/clients_remote_data_source.dart`, `data/repositories/clients_repository_impl.dart`.
- Providers: `presentation/providers/clients_providers.dart`.

### Tests
- Use cases (7): delegate and return the repository's `Either` unchanged.
- Models: real payloads from `api-examples.json` (client list item, project with `1250.5` and `2230.75`), integer and
  `.0` number forms, nulls, unknown enum value, request `toJson` shape (camelCase, nulls present, `yyyy-MM-dd`,
  numbers as numbers).
- Data source: each path, method, query and body; malformed envelope throws.
- Repository: success → `Right(entity)`; `VALIDATION_ERROR`, `INVALID_STATE`, `NOT_FOUND`, `FORBIDDEN` and a network
  exception → matching `Left(Failure)`.

### Dependencies
None new. Foundation F1 to F8 are Verified (`docs/features/README.md`).

### Risks and open questions
1. Remaining project credit per client or per owned project has no Clients endpoint. Not computed here (it is a
   server-owned ledger roll-up). Open question: add a summary field or endpoint?
2. `GET /clients` searches name, place and phone, not email, while the UX spec says email. Recorded, not worked
   around.
3. `ProjectDto` is duplicated here as `OwnedProject` until the Projects feature exists; follow-up to merge once the
   Projects domain lands.
4. Area values use `Decimal` (scale 2) though they are not money, because the API rounds them to 2 places.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (self-review; no independent subagent was available in this run).

### Checklist
Common:
- [x] Every source was re-read, not assumed (contracts, both services, controller, enums, examples)
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses (credit roll-up, email search)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no platform code)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json`
- [x] Money, quantity and rate use `Decimal` (no money fields here; area also `Decimal`)
- [x] No server-owned rule is reimplemented (area total, archive-vs-delete, visibility)
- [x] Each error code the endpoints can return is handled (via `guard()` and the shared `Failure` mapping)
- [x] Idempotent writes identified from `endpoints.md` (none in this module)
- [x] Any ported calculator has C#-generated parity values (none ported)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `ClientDto`/`ProjectDto` absent from `openapi.json` schemas | Medium | Shape taken from the C# records and checked against `api-examples.json` |
| DELETE is delete-or-archive, not archive | High | Modeled as `RemoveClient` returning `ClientRemoval`; UI copy states both outcomes |
| `projectCount` counts only non-archived projects while DELETE checks all projects | Medium | UI never predicts the outcome from `projectCount`; it reads the result |
| Enum annotations would put `json_annotation` in domain | Low | Converters live in `data/` |
| `totalSqftOverride` equal to the computed sum is treated as no override by the server | Low | Sent as entered; server decides |

#### Review findings, 2026-11-12 (external review, fixed in this pass)
| Finding | Severity | Checked against | Verdict | What was done |
|---|---|---|---|---|
| Clients keeps its own copy of the project domain and of `POST /clients/{clientId}/projects` (`OwnedProject`, `OwnedProjectInput`, enums, converters, `OwnedProjectModel`, `OwnedProjectRequestModel`, `CreateClientProject`, own form); Projects now implements the same endpoint and `ProjectDto` | Medium | `owned_project.dart:9-10` ("merge them once the Projects domain exists"); `projects/domain/usecases/create_project.dart`, `list_projects.dart`, `entities/project_queries.dart` (`ProjectListQuery.clientId`, `ProjectDraft`), `projects/data/models/project_request_model.dart`; .NET `ProjectContracts.cs` `ProjectRequest`/`ProjectDto`, `ProjectService.ListForClientAsync` (= `ListAsync` with `ClientId`) | Correct | Deleted `owned_project.dart`, `owned_project_enums.dart`, `owned_project_input.dart`, `create_client_project.dart`, `get_client_projects.dart`, `ClientProjectsQuery`, `owned_project_model.dart`, `owned_project_request_model.dart`, `owned_project_enum_converters.dart`, `owned_project_form_fields.dart`, the two repository and data-source methods, and their tests (`owned_project_models_test.dart`, `create_client_project_test.dart`, `get_client_projects_test.dart`, the client-project cases in the data-source and repository tests). Clients now uses the Projects domain (`Project`, `ProjectDraft`, `ProjectListQuery`, `CreateProject`, `ListProjects`) and the Projects form field specs with the owner locked. See 03-wiring.md Deviation 7 for the cross-feature presentation imports this needs |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
- Domain: `lib/features/clients/domain/entities/` `client.dart`, `client_input.dart`, `client_removal.dart`,
  `clients_query.dart` (`ClientsQuery`, `ClientProjectsQuery`), `owned_project.dart`, `owned_project_enums.dart`,
  `owned_project_input.dart`; `domain/repositories/clients_repository.dart`; `domain/usecases/` `get_clients.dart`,
  `get_client.dart`, `create_client.dart`, `update_client.dart` (`UpdateClientParams`), `remove_client.dart`,
  `get_client_projects.dart`, `create_client_project.dart` (`CreateClientProjectParams`).
- Data: `data/models/` `client_model.dart`, `owned_project_model.dart`, `client_removal_model.dart`,
  `client_request_model.dart`, `owned_project_request_model.dart`, `owned_project_enum_converters.dart`;
  `data/datasources/clients_remote_data_source.dart`; `data/repositories/clients_repository_impl.dart`.
- Providers: `presentation/providers/clients_providers.dart` (data source, repository, seven use cases).
- Tests: `test/features/clients/domain/usecases/*_test.dart` (7 files), `data/models/client_models_test.dart`,
  `data/models/owned_project_models_test.dart`, `data/datasources/clients_remote_data_source_test.dart`,
  `data/repositories/clients_repository_impl_test.dart`; fixtures `test/features/clients/fixtures/clients_fixtures.dart`
  (payloads from `api-examples.json`), mocks `test/features/clients/helpers/clients_mocks.dart`.
- Generated files (`*.freezed.dart`, `*.g.dart`) were produced by a build_runner run outside this step; they were not
  edited by hand.

### Deviations from plan
0. 2026-11-12: the `OwnedProject*` types, `GetClientProjects`, `CreateClientProject` and their models listed in the
   Plan, Design and Changes above were removed in favour of the Projects domain (see Review findings). Those sections
   are kept as the record of what was first built.
1. Paths are encoded with `Uri.encodeComponent` on the id. Ids are GUIDs, so this changes nothing on the wire; it
   guards against a malformed deep-link id producing a different path.
2. `ClientRemovalModel.toEntity()` throws `ServerException` when both or neither flags are set, so a malformed
   result becomes a failure through `guard()` rather than a silent guess.

### Verification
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
| Live API check | Not run: the API was not started in this step |

### Follow-ups
- ~~Merge `OwnedProject` with the Projects feature's domain entity once it exists.~~ Done 2026-11-12 (review findings).
- Credit roll-up endpoint (open question 1).
