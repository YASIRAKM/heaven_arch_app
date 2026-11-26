# People & crew

**React source:** `../workledger-operations/src/data/modules.ts` (`modules.people`), `src/components/ModulePage.tsx`
(generic `ModuleDataPage`, no `people` branch), `src/app/App.tsx` (`/operations/people`), `src/app/navigation.ts`
**UX spec:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.3 and the "People and crew" checklist
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Employees/` (`EmployeeContracts.cs`,
`EmployeeService.cs`), `src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs` (`EmployeesController`)
**Flutter:** `lib/features/people/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-12) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-12) | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-11: the user pre-approved all stages, including money, ledger, auth and token changes ("pre-approved by
  user on 2026-11-11 (incl. money/auth)", relayed by the workflow task). People touches no ledger.
- The .NET API is the source of truth: the form follows `EmployeeRequest` (daily or monthly wage, separate hourly and
  per-shift overtime rates), not the prototype's single "overtime rate + unit".
- Employee advances (`/employees/{id}/advances`) belong to the Advances module; People only shows the server's
  `openAdvances` figure.

## Known gaps
- Open questions in [01-ui.md](01-ui.md#risks-and-open-questions): employee ID display, role list, the React
  "Attendance today" and "Weekly payroll" metrics.
- No restore for an archived employee: the API has no endpoint for it.
- Verified 2026-11-12: codegen, format, analyze and tests pass for this feature's paths. Not checked: `flutter build web`/`windows` (not run), iOS/macOS (cannot build on Windows), a live API.
