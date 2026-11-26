# Audit

**React source:** none. The prototype has no audit screen; the UX spec asks for audited corrections and history
(`../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md`, sections 4.x "Decisions, states, recovery" and the
role table) but does not design a log.
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Audit/AuditQueryService.cs`,
`src/HeavenArchitecture.Api/Controllers/ReportsController.cs` (`AuditController`)
**Flutter:** `lib/features/audit/`

| Stage | Status | Doc |
|---|---|---|
| UI | Folded into Wiring (no prototype screen to port) | [03-wiring.md](03-wiring.md) |
| Logic | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [02-logic.md](02-logic.md) |
| Wiring | In progress: built 2026-11-21, scoped verify passed 2026-11-21 (route not registered, no live API check) | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-19, user decision 4 (direct answer): "Do the cleanup: ... missing APIs (... Audit ...)". Recorded as the
  approval for this feature.

## Known gaps
- Route not registered yet: the integration step adds the path to `routes.dart` and mounts `auditRoutes(...)`.
- `GetRecordHistory` is built for other features' "History" sections; no feature calls it yet.
- Entity types and actions are free text: the API has no catalogue endpoint.
