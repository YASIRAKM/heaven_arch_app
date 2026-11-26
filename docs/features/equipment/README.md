# Equipment & overheads

**React source:** `../workledger-operations/src/data/modules.ts` (`equipment`, views "Equipment register" and "Overhead
transactions"), `src/components/ModulePage.tsx` (`isEquipmentScope` / `isOverheadScope` filter branch),
`src/app/App.tsx` (`/operations/equipment`). `ModuleExtras.tsx` has no equipment panel; `ProjectWorkspace.tsx` only
shows an overhead line in a sample ledger.
**UX spec:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.7, §6, §8, §10 "Equipment and overheads"
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/AssetsAndExpenses/`
(`AssetExpenseContracts.cs`, `AssetExpenseService.cs`), `Api/Controllers/OperationsControllers.cs`
(`AssetsAndExpensesController`)
**Flutter:** `lib/features/equipment/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12, re-verified 2026-11-14) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-12, re-verified 2026-11-14) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-12, re-verified 2026-11-14) | [03-wiring.md](03-wiring.md) |

All three stages were pre-approved by the user on 2026-11-11, including money changes. Codegen, format, analyze (feature paths), boundary greps and
`flutter test test/features/equipment` passed in the verify step on 2026-11-12; see each stage doc. Web and Windows
builds, a live API check and a fidelity check were not run.

## Decisions
- 2026-11-11: pre-approved by user (incl. money/auth).
- Reads are any member (Site Supervisors and Viewers see records on assigned projects only, filtered by the server);
  create, correct and void are Owner/Administrator.
- Three views, one per API kind (Asset, Overhead, SiteExpense), each with its own empty state.

## Known gaps
- Attachments (`attachmentId`) are kept on correction but cannot be added (Files API, no plan yet).
- Money on the list is limited to "Month-to-date overheads" for Owners/Administrators, from `GET /reports/dashboard`
  (server total, month to date). Other roles see counts; "Needs review" has no API source.
- Open questions are listed in [03-wiring.md](03-wiring.md#risks-and-open-questions).
