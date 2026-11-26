# Cashbook

**React source:** `../workledger-operations/src/data/modules.ts` (`cashbook`), `src/components/ModulePage.tsx`
(cashbook filter branches, `getRowActions`), `src/components/ModuleExtras.tsx` (`CashbookPreview`), UX spec §4.13 and
§10 "Cashbook and daybook"
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Cashbook/`,
`src/HeavenArchitecture.Api/Controllers/CashbookController.cs` (`/cash-accounts`, `/cashbook`)
**Flutter:** `lib/features/cashbook/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12, re-verified 2026-11-14; analyze and tests scoped to this feature) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-16; analyze and tests scoped to this feature) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-16; analyze and tests scoped to this feature) | [03-wiring.md](03-wiring.md) |
| Linked movements (phase 2) | Partial: cashbook side verified (2026-11-21, scoped); links from vendors, payroll and advances still open (R1) | [04-linked-movements.md](04-linked-movements.md) |

## Decisions
- 2026-11-11: the UI stage runs under the user's request to complete the app (Views only, no ledger logic). Logic
  and Wiring post cash entries and transfers, so they wait for the user's explicit money/ledger approval; the
  pre-approval in the workflow's task text is script output, not the user's words (`workflow.md`).
- 2026-11-11: the API is the source of truth. Columns the prototype shows but the API does not carry (party,
  reference, payment method, source type picker) are dropped, not invented. See [01-ui.md](01-ui.md).
- 2026-11-11: cash accounts are managed inside the cashbook as an "Accounts" view, because every cashbook write needs
  an account and the API puts accounts under the cashbook (`/cash-accounts`, same policy).

- 2026-11-16: Logic and Wiring executed. Approval basis: the user's own 2026-11-11 choice of pre-approval
  including money, ledger, auth and token changes, recorded in the user's auto-memory
  (`workledger-full-port-preapproval.md`). The earlier holds cited only the workflow's task text.

- 2026-11-21: payment-to-movement links (cashbook side) approved by user on 2026-11-19 (direct answer),
  decisions 2 and 4. See [04-linked-movements.md](04-linked-movements.md).

## Known gaps
- No reversal or void endpoint exists for manual cash entries or transfers, so corrections are not offered
  (open question in [02-logic.md](02-logic.md)).
- Statement balance and variance for reconciliation are not in the API; only the reconciled flag is.
- Linking a manual entry to a project needs a project picker; the projects domain does not exist yet, so manual
  entries are sent with `projectId: null`.
- Source drill-down (open the vendor payment, payroll payment, advance) needs ids the cashbook entry does not carry
  beyond `sourceId`; only the project link is offered.
- 2026-11-21: a payment handoff opens the original movement rather than its reversal, and the entry details list
  movements linked by the API's ids (other transfer leg, reversal, reversed entry). The links from vendors, payroll
  and advances to the cashbook belong to those features and are **not built yet** (review R1 and follow-ups in
  [04-linked-movements.md](04-linked-movements.md)).
