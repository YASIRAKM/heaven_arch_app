# F1 Error parsing and F2 Failure types

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Every API error reaches the domain as a typed `Failure` that keeps the server's `code`, `message`, `fields` and
`traceId`, so screens can branch on the kind of failure and show field errors inline.

### Sources
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Middleware/ExceptionHandlingMiddleware.cs` (exception to status and code)
- `../HeavenArchitecture/src/HeavenArchitecture.Domain/Exceptions/DomainExceptions.cs` (codes per exception)
- `../HeavenArchitecture/src/HeavenArchitecture.Application/Common/ApiResponse.cs` (`ApiErrorResponse`, `ApiError`)
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Filters/ValidationFilter.cs` (`VALIDATION_ERROR` with camelCase `fields`)
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Filters/IdempotentAttribute.cs` (`IDEMPOTENCY_CONFLICT`, 400 on long key)
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Program.cs` lines 97-120 (`UNAUTHENTICATED`, `FORBIDDEN` from JWT events),
  lines 168-176 (`RATE_LIMITED`)
- `../HeavenArchitecture/docs/api/endpoints.md` section 3 (error table)
- `.claude/skills/port-dotnet-logic/references/contract-mapping.md` (exceptions and errors table)
- `.claude/rules/wiring.md` (failure to UI table)
- Current code: `lib/core/error/exceptions.dart`, `failures.dart`, `error_mapper.dart`,
  `lib/core/network/dio_api_client.dart` (`_extractMessage`), `lib/shared/error/failure_message.dart`

### Error codes found in the API
| HTTP | Code | Source |
|---|---|---|
| 400 | `VALIDATION_ERROR` (with `fields`) | `ValidationException`, FluentValidation, `ValidationFilter`, `BadHttpRequestException`, long idempotency key |
| 400 | `BUSINESS_RULE_VIOLATION` | `BusinessRuleException` |
| 400 | `FILE_UPLOAD_FAILED` (413 for too large) | `FileUploadException`, `BadHttpRequestException` 413 |
| 400 | `GOOGLE_NOT_CONFIGURED` | Google sign-in |
| 401 | `UNAUTHENTICATED` | `UnauthenticatedException`, JWT `OnChallenge` |
| 403 | `FORBIDDEN` | `ForbiddenException`, JWT `OnForbidden` |
| 404 | `NOT_FOUND` | `NotFoundException` |
| 409 | `CONFLICT`, `DUPLICATE_RECORD`, `IDEMPOTENCY_CONFLICT` | `ConflictException`, unique violation, idempotency filter |
| 409 | `INVALID_STATE`, `PROJECT_CLOSED` | `InvalidStateException`, `ProjectClosedException` |
| 429 | `RATE_LIMITED` | rate limiter `OnRejected` |
| 499 | `REQUEST_CANCELLED` | `OperationCanceledException` |
| 502 | `PROCESSING_FAILED` | `ProcessingException` |
| 500 | `INTERNAL_ERROR` | anything else |

### Scope
- In scope: `ServerException` gains `code`, `fields`, `traceId`; a parser for the error envelope; `ApiErrorCodes`
  constants; new `Failure` cases; `mapErrorToFailure` by code with a status fallback; `failureMessage` update; a
  helper that turns validation fields into the `Map<String, String>` the auth forms already use.
- Out of scope: wiring failures into any screen (each feature's wiring stage), auth refresh on 401 (F5).

### Design
- `ServerException(message, {statusCode, code, fields, traceId})`. `fields` is `Map<String, List<String>>`, empty
  when absent.
- `parseServerError({statusCode, body, statusMessage})` in `lib/core/network/api_error_parser.dart`: reads
  `{ error: { code, message, fields, traceId } }`; also accepts a JSON string body; falls back to a top-level
  `message` string, then the HTTP status message, then `Server error`. Never throws.
- `Failure` (sealed, freezed) cases:
  `validation(message, fields, traceId)`, `businessRule(message, code, traceId)`, `unauthorized(message, traceId)`,
  `forbidden(message, traceId)`, `notFound(message, traceId)`, `conflict(message, code, traceId)`,
  `invalidState(message, code, traceId)`, `rateLimited(message, traceId)`, `server(message, statusCode, code, traceId)`,
  plus the existing `network`, `cache`, `unexpected`.
- Mapping by `code` first: the table above. Unknown or missing code falls back on status: 400 with fields to
  validation, 401 unauthorized, 403 forbidden, 404 not found, 409 conflict, 429 rate limited, other to server.
  `FILE_UPLOAD_FAILED` and `GOOGLE_NOT_CONFIGURED` go to `businessRule` per `contract-mapping.md`.
  `PROCESSING_FAILED`, `INTERNAL_ERROR`, `REQUEST_CANCELLED` go to `server`.
- 401 keeps the server's message (a wrong password reads "Invalid email or password", not "Session expired").
- `failureMessage`: not found reads "Not found, or you don't have access." (per `dotnet-to-flutter.md`);
  server and unexpected failures append `Reference: <traceId>` when present (wiring table: generic message plus
  trace id); every other case shows the server message.
- `failureFieldErrors(Failure)` returns the first message per field for validation failures, else empty.

### Files
- `lib/core/error/`: `exceptions.dart`, `failures.dart`, `error_mapper.dart`, `api_error_codes.dart` (new)
- `lib/core/network/`: `api_error_parser.dart` (new), `dio_api_client.dart`
- `lib/shared/error/failure_message.dart`
- Tests: `test/core/error/error_mapper_test.dart`, `test/core/network/api_error_parser_test.dart`,
  `test/core/network/dio_api_client_test.dart`, `test/shared/error/failure_message_test.dart`

### Tests
Parser: full envelope, missing fields, JSON-string body, legacy `message`, non-JSON body, null body.
Mapper: every code in the table, status fallbacks, 401 keeps message, trace id carried.
`DioApiClient`: a 400 envelope response becomes a `ServerException` with code, fields and trace id (through a fake
`HttpClientAdapter`, no network).

### Dependencies
None.

### Risks and open questions
- None blocking. `GOOGLE_NOT_CONFIGURED` is mapped to `businessRule` as `contract-mapping.md` says.

## 2. Review

**Reviewed by:** Claude on 2026-11-11. No subagent tool was available in this session, so the independent read
required for auth-touching stages was not possible; the sources above were re-opened instead.

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md`
- [x] Works on compact, medium and expanded, and on web (no UI; no `dart:io`)
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match the `ApiError` class in `ApiResponse.cs`
- [ ] Money, quantity and rate use `Decimal` (not applicable)
- [x] No server-owned rule is reimplemented
- [x] Each error code the API can return is handled
- [ ] Idempotent writes identified (not applicable here; see F6)
- [ ] Any ported calculator has parity values (not applicable)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `endpoints.md` section 3 omits `REQUEST_CANCELLED` (499), which the middleware emits | Low | Mapped to `server` |
| The idempotency filter returns 400 `VALIDATION_ERROR` with no `fields` for a key over 200 characters | Low | Code-first mapping still gives `validation`; empty fields is allowed |
| Rate limiter and JWT events use `TraceIdentifier`, not `Activity.Current.Id`, so trace ids have two shapes | Low | Treated as an opaque string |
| Existing `failureMessage` tests expect the bare server message | Low | Reference is appended only when a trace id is present, so they still pass |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as relayed by the workflow orchestrator. The user's own words in this session were "complete it with all claude skills i added"; the explicit money/auth naming came from the orchestrator's task text, so confirm it if that matters.

### Foundation review (2026-11-11)
| Finding | Severity | Checked against code | What was done |
|---|---|---|---|
| Network and cancel errors showed Dio's internal English text ("The connection errored: XMLHttpRequest onError ...", "took longer than 0:00:30 ..."); cancel became `ServerException` and was shown as a server error | Medium | Confirmed: `_toAppException` passed `e.message` into `NetworkException`/`ServerException`, and `failureMessage` showed `NetworkFailure.message` unchanged | Fixed. New `NetworkErrorKind` (`noConnection`, `timeout`, `badCertificate`, `cancelled`) on `NetworkException` and `Failure.network`. `DioApiClient` maps timeouts to `timeout`, `connectionError` to `noConnection`, `badCertificate` to `badCertificate`, `cancel` to `cancelled`, and `unknown` to a `ServerException` with neutral text. `failureMessage` picks a fixed message per kind and never shows the diagnostic message. Dio's text stays in `message` for diagnostics; `LoggingInterceptor` already logs the full `DioException` outside production, so `DioApiClient` gained no logger. The user-facing text stays in `shared/error`, keeping it out of the data layer. The `ApiClient` contract (only `ServerException`/`NetworkException`) is unchanged |

Files: `lib/core/error/network_error_kind.dart` (new), `exceptions.dart`, `failures.dart` (re-exports the enum),
`error_mapper.dart`, `lib/core/network/dio_api_client.dart`, `lib/shared/error/failure_message.dart`. Tests: 8 new
cases in `test/core/network/dio_api_client_test.dart` (one per `DioExceptionType` plus a check that the shown text never
contains Dio's message), 1 in `test/core/error/error_mapper_test.dart`, 3 in `test/shared/error/failure_message_test.dart`.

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
- `lib/core/error/exceptions.dart`: `ServerException` gains `code`, `fields`, `traceId`.
- `lib/core/error/api_error_codes.dart` (new): every code the API sends.
- `lib/core/error/failures.dart`: added `validation`, `businessRule`, `forbidden`, `notFound`, `conflict`,
  `invalidState`, `rateLimited`; `unauthorized` and `server` carry `traceId` (`server` also `code`).
- `lib/core/error/error_mapper.dart`: code-first mapping with status fallback; 401 keeps the server message.
- `lib/core/network/api_error_parser.dart` (new); `dio_api_client.dart` uses it (old `_extractMessage` removed).
- `lib/shared/error/failure_message.dart`: covers every case; adds `failureFieldErrors`.
- Tests: `test/core/error/error_mapper_test.dart` (27), `test/core/network/api_error_parser_test.dart` (8),
  `test/core/network/dio_api_client_test.dart` (6, shared with F6/F7), `test/shared/error/failure_message_test.dart` (6).

### Deviations from plan
None.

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
- Screens adopt `failureMessage` and `failureFieldErrors` in their wiring stages.
- F5 decides how a 401 during a session triggers refresh before the failure reaches the UI.
