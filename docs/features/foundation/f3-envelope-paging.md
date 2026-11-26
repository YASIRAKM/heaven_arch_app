# F3 Envelope and paging

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Data sources unwrap `{ data, meta }` through one shared helper, and paged lists come back as a domain `Paged<T>`.

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Common/ApiResponse.cs` (`ApiResponse<T>`, `PageMeta`)
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Common/Paging.cs` (`PagedResult`, `PagingQuery`: page
  min 1, pageSize default 25, max 200, `TotalPages = ceil(total / pageSize)`)
- `../HeavenArchitecture/docs/api/endpoints.md` section 3 and the list endpoints in section 6
  (`?search&includeArchived&page&pageSize`, `?from&to&status...`)
- `.claude/skills/port-dotnet-logic/references/contract-mapping.md` (Paging)

### Scope
- In scope: `unwrapData`, `unwrapPaged`, `Paged<T>`, `PageRequest`, `buildQueryParameters`.
- Out of scope: per-feature filter types.

### Design
- `lib/core/usecase/paged.dart` (domain-visible, pure Dart): `Paged<T>` (freezed, generic): `items`, `page`,
  `pageSize`, `totalCount`, `totalPages`, `hasNextPage`, `isEmpty`, `map`. `PageRequest` (`page`, `pageSize`,
  `search`) clamps like the server's `PagingQuery` (page < 1 to 1, pageSize < 1 to 25, over 200 to 200). Placed in
  `core/usecase/` because the domain may import it (see `architecture.md` import table).
- `lib/core/network/api_envelope.dart` (data layer): `unwrapData<T>(body, parse)` and
  `unwrapPaged<T>(body, parseItem)`. A body without `data`, or a paged body without valid `meta`, throws
  `ServerException('Unexpected response from the server.')` so `guard()` maps it to a failure.
- `lib/core/network/query_parameters.dart`: `buildQueryParameters({PageRequest? page, Map<String, Object?> filters})`.
  Drops nulls and blank strings, trims search, writes `bool` as `true`/`false`, `DateTime` as `yyyy-MM-dd`
  (only date filters exist in the API), enums must be converted by the caller (PascalCase).

### Files
`lib/core/usecase/paged.dart`, `lib/core/network/api_envelope.dart`, `lib/core/network/query_parameters.dart`, tests
mirroring each.

### Tests
Unwrap object, unwrap null data, missing `data`, non-map body; paged meta parsing with `int` and `num`, invalid meta;
`Paged.map`, `hasNextPage`; `PageRequest` clamping; query builder drops empties and formats bools and dates.

### Dependencies
F8 (date-only formatting for date filters).

### Risks and open questions
None.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (sources re-opened).

### Checklist
- [x] Every source was re-read, not assumed
- [x] Nothing invented: clamping mirrors `PagingQuery` exactly
- [x] Fits `architecture.md` (domain type in `core/usecase`, parsing in `core/network`)
- [x] No `dart:io`; web-safe
- [x] Test plan covers the helpers

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `ApiResponse.Ok` sends `meta: {}` for non-paged responses | Low | `unwrapData` ignores `meta` |
| `data` can legitimately be `null` (`T? Data`) | Low | `unwrapData` passes `null` to the parser rather than failing; `data` key must exist |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as relayed by the workflow orchestrator. The user's own words in this session were "complete it with all claude skills i added"; the explicit money/auth naming came from the orchestrator's task text, so confirm it if that matters.

## 3. Execution

### Changes
- `lib/core/usecase/paged.dart` (new): `Paged<T>` (freezed), `PageRequest`.
- `lib/core/network/api_envelope.dart` (new): `unwrapData`, `unwrapObject`, `unwrapPaged`.
- `lib/core/network/query_parameters.dart` (new): `buildQueryParameters`.
- Tests: `test/core/usecase/paged_test.dart` (7), `test/core/network/api_envelope_test.dart` (10),
  `test/core/network/query_parameters_test.dart` (4).

### Deviations from plan
1. Added `unwrapObject` (object payload helper on top of `unwrapData`), the common single-record case.
2. `buildQueryParameters` rejects a raw Dart enum with `ArgumentError` instead of silently sending its Dart
   name, which the API would not bind.

### Verification
Run on 2026-11-11 after all five foundation items were built (one shared run).

| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 16s; wrote 9 outputs.` |
| Format | Pass: `Formatted 119 files (0 changed) in 0.26 seconds.` |
| `flutter analyze` | Pass: `No issues found! (ran in 3.3s)` |
| Architecture boundaries | Pass: no Flutter, Riverpod or Dio import in `lib/core/usecase`, `lib/core/json`, `date_only.dart`; only hits were a doc comment mentioning `dart:io` and `checkConnectivity(` (false positives) |
| `flutter test` | Pass: `00:22 +766: All tests passed!` |
| `flutter build web` | Pass: `Built build\web` |
| `flutter build windows` | Pass: `Built build\windows\x64\runner\Release\heavens_architecture.exe` |
| Android, Linux | Not built |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked against a running API |

### Follow-ups
- Feature filter types convert enums to PascalCase before calling `buildQueryParameters`.
