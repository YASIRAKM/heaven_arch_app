# Advances

**React source:** `../workledger-operations/src/data/modules.ts` (`modules.advances` and its `views`),
`src/components/ModulePage.tsx` (advances branches, lines 252 and 372), `src/app/App.tsx` (`/money/advances`)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Projects/ProjectContracts.cs`
(client advances), `.../Features/Employees/EmployeeContracts.cs` and `EmployeeService.cs` (salary advances),
`.../Features/Cashbook/CashbookContracts.cs` (`CashAccountDto`), `docs/api/endpoints.md` §6.2, §6.4, §6.5
**Flutter:** `lib/features/advances/`

| Stage | Status | Doc |
|---|---|---|
| UI | Approved by user 2026-11-19 (direct answer); money writes enabled. 2026-11-21 re-check Verified (automated, feature-scoped); visual fidelity check open | [01-ui.md](01-ui.md) |
| Logic | Approved by user 2026-11-19 (direct answer); money writes enabled. 2026-11-21 re-check Verified (automated, feature-scoped) | [02-logic.md](02-logic.md) |
| Wiring | Approved by user 2026-11-19 (direct answer); money writes enabled. 2026-11-21 re-check Verified (automated, feature-scoped); live API check open | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-12: the API has no business-wide advances list, so each flow is scoped to one project (client receipts)
  or one employee (salary advances), chosen in the page and kept in the URL.
- 2026-11-12: Site Supervisors and Viewers get no advance actions and no employee-advance reads, matching the
  `Access` column and UX §8 ("site supervisors are not granted advance authority").
- Approval: the orchestrating workflow's task text states the user pre-approved all stages on 2026-11-11,
  including money changes. The user's own message for that run was "continue", so the stages were held as Blocked.
- 2026-11-19: **Approved by user on 2026-11-19 (direct answer)**: record client receipt, pay employee advance and
  cancel employee advance are confirmed and enabled, faithful to the .NET rules.
- 2026-11-21: re-check against .NET (see the Re-check section of each stage doc). Fixed: an advance linked to an
  unpaid payroll payment was labelled "Recovered"; .NET marks it Recovered only when the payment is paid.

## Known gaps
- No cross-project list of receipts or cross-employee list of advances (no endpoint).
- Employee advance has no payment method or reference in the API (`EmployeeAdvanceRequest`); the React form's
  Method and Reference are not shown.
- Payroll allocation trail: the API exposes only `recoveredInPaymentId`, not the payroll period or the deducted
  amount; the row shows "Recovered in payroll" without a link.
- Client receipts cannot be voided from the app: no void endpoint for client advances exists in `endpoints.md`.
- Partial payroll recovery is not tracked by the API (net floored at 0, advance still marked Recovered when paid).
- No validated maximum amount in the API (only the `decimal(18,2)` column).
