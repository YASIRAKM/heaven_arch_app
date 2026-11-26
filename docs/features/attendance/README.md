# Attendance

**React source:** `../workledger-operations/src/data/modules.ts` (`modules.attendance`),
`src/components/ModulePage.tsx` (lines 390 and 399: "Review payroll" handoff and the date button for
`moduleKey === 'attendance'`), `src/app/App.tsx` (`/operations/attendance`)
**UX spec:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.4, Journey C, and the "Attendance"
checklist
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Attendance/`
(`AttendanceContracts.cs`, `AttendanceService.cs`), `src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs`
(`AttendanceController`), `Application/Common/ProjectAccessService.cs`
**Flutter:** `lib/features/attendance/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-12) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-12) | [03-wiring.md](03-wiring.md) |
| Quick entry, weekly matrix, payroll-week link | Verified (2026-11-21, scoped: codegen, format, analyze, tests, boundaries; no live API, no builds) | [04-quick-entry-matrix.md](04-quick-entry-matrix.md) |

## Decisions
- 2026-11-11: the user pre-approved all stages, including money, ledger, auth and token changes ("pre-approved by
  user on 2026-11-11 (incl. money/auth)", relayed by the workflow task). Attendance posts to no ledger.
- The API wins over the prototype: overtime is two fields (hours 0 to 24, shifts 0 to 3), one project per row,
  payable units come from the server.
- A Site Supervisor must allocate an assigned project: `ProjectAccessService.EnsureCanAccessAsync(null)` refuses rows
  without one for anyone but Owner and Administrator.
- 2026-11-19: quick entry (bulk attendance screen) approved by user on 2026-11-19 (direct answer), decision 4 as
  relayed to the 2026-11-21 step. See [04-quick-entry-matrix.md](04-quick-entry-matrix.md).

## Known gaps
- "Needs review" filter: the API has no review field or query and the UX leaves the flag undefined; not built.
- Weekly matrix is built client-side from `GET /attendance` (no matrix endpoint), capped at 2000 rows per week.
- Open questions in [01-ui.md](01-ui.md#risks-and-open-questions): "Needs review" flags, weekly matrix, split
  allocation, correction history, quick/bulk entry (quick entry and the matrix are now built and verified 2026-11-21 for the scoped checks: see
  [04-quick-entry-matrix.md](04-quick-entry-matrix.md)).
- Verified 2026-11-12: codegen, format, analyze and tests pass for this feature's paths. Not checked: `flutter build web`/`windows` (not run), iOS/macOS (cannot build on Windows), a live API.
