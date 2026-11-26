---
trigger: glob
globs: "lib/core/**, lib/features/*/domain/**, lib/features/*/data/**"
description: "Rules for porting ASP.NET Core 10 API contracts, numbers/Decimal, wire formats, errors, idempotency, sessions, and uploads from ../HeavenArchitecture into Flutter domain and data layers."
---
# .NET API to Flutter logic rules

Source: `../HeavenArchitecture` (ASP.NET Core 10). Contract: `docs/api/endpoints.md` and
`docs/api/openapi.json`, with real payloads in `docs/api/api-examples.json`. The folder names are
easy to confuse: `HeavenArchitecture` is the API, `heavens_architecture` is this app.
Procedure: `port-dotnet-logic` skill (`.agents/skills/port-dotnet-logic/SKILL.md`).

## The server is the source of truth
The API owns tenancy, permissions, ledgers, posting, payroll, settlement, document numbers and audit.
Flutter calls it; it does not reimplement it.

| Logic in the API | In Flutter |
|---|---|
| Ledger posting, approvals, status transitions, payroll generation, settlement, document numbers | Never reimplemented. Call the endpoint and show the result. |
| Calculators (`Domain/Calculations`) | Port only when a screen needs a live preview before saving. Label it as a preview, and show the server's value once saved. |
| FluentValidation rules | Mirror simple field checks for fast feedback. The server result still decides. |
| Roles and policies | Used only to choose what to show. Never treated as enforcement. |

Never send computed totals as authoritative input unless the request contract asks for them.

## Numbers and money
- Money, quantity and rate use `Decimal` (`decimal` package). **Never `double`.** The API forbids it for
  the same reason, and a preview that drifts by a paisa destroys trust in the ledger.
- Scales: money 2, quantity 3, rate 4. Round money like `Money.Round`: 2 places, half away from zero.
- The API sends these as JSON numbers, with or without a decimal point (`118`, `200000.0`). Parse from
  `num`, never cast to `double` or `int`. Go through `num.toString()` so no float arithmetic happens.
- Send JSON numbers, as the contract documents, unless a foundation decision says otherwise.
- A ported calculator needs parity tests with values produced by the C# code. See
  `.agents/skills/port-dotnet-logic/references/calculators.md`.

## Wire format
- JSON properties are camelCase. Nulls are present, not omitted.
- Enums are **PascalCase** strings (`"Active"`), while Dart members are lowerCamelCase. Use
  `@JsonEnum(fieldRename: FieldRename.pascal)`, or a plain enum will fail on every value.
- Every enum has a safe unknown value, so a new server value cannot crash an older app.
- Ids are GUID strings. Never parse or generate them for server records.
- `DateOnly` is `yyyy-MM-dd` with no time zone. Never convert it through local time, or dates shift by a day.
- `*Utc` timestamps stay UTC. Convert to local only for display.
- Never send `BusinessId`. The server takes it from the token.

## Envelopes and errors
- Success is `{ data, meta }`; paged `meta` has `page`, `pageSize`, `totalCount`, `totalPages`.
- Errors are `{ error: { code, message, fields, traceId } }`. Branch on `code`, never on message text.
- Keep `traceId` in logs and failures so a support report can be matched to the server.
- `SiteSupervisor` and `Viewer` get **404**, not 403, for unassigned projects. Show "not found or no
  access", not a broken page.

## Writes
- Idempotent endpoints: create one `Idempotency-Key` per user intent, not per attempt. Reuse it for
  retries of the same request; make a new one if the payload changes, or the API returns
  `IDEMPOTENCY_CONFLICT`. Keys last 24 hours and are at most 200 characters.
- Do not auto-retry a money write that lacks an idempotency key.
- Posted records are corrected through reversal or void endpoints, with a reason. Never offer edit or
  delete on ledger history.

## Sessions
- Refresh tokens **rotate, and reuse revokes the whole family**. Two parallel refreshes sign the user
  out. Refresh must be single-flight: one call, every other 401 waits for it.
- Save the new refresh token before retrying requests.
- Access tokens last 15 minutes; refresh tokens 30 days.

## Uploads and files
- Uploads are `multipart/form-data`, up to 25 MB, and rate limited. Web has no file paths, so use bytes.
- File links are signed and expire. Fetch a fresh one; never store them.
