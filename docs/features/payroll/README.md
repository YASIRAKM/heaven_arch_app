# Payroll

**React source:** `../workledger-operations/src/data/modules.ts` (`payroll`), `src/components/ModulePage.tsx`
(`getRowActions` payroll branch, attendance handoff callout), `src/components/ModuleExtras.tsx` (`PayrollPreview`),
`docs/WorkLedger-Complete-UX-Flow.md` §4.12, Journey C, §10 "Weekly payroll" checklist
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Payroll/`
(`PayrollContracts.cs`, `PayrollService.cs`), `src/HeavenArchitecture.Api/Controllers/PeopleControllers.cs`
(`PayrollController`), `docs/api/endpoints.md` §4 and §6.5
**Flutter:** `lib/features/payroll/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified 2026-11-12, re-verified 2026-11-14 and 2026-11-16 (analyze + tests) | [01-ui.md](01-ui.md) |
| Logic | Verified 2026-11-12, re-verified 2026-11-14 and 2026-11-16 (analyze + tests) | [02-logic.md](02-logic.md) |
| Wiring | Verified 2026-11-12, re-verified 2026-11-14 and 2026-11-16 (analyze + tests); R2 fixed 2026-11-18 by [F13](../foundation/f13-ledger-revision.md) | [03-wiring.md](03-wiring.md) |
| PDF download + money approval record (phase 2) | Verified 2026-11-21 (analyze + tests for feature paths) | [04-pdf-download.md](04-pdf-download.md) |

## Decisions
- Approved by user on 2026-11-19 (direct answer): money/ledger approval confirmed for payroll generate, approve,
  mark paid and cancel (closes Q1). All four are built and offered to Owner/Administrator per the .NET rules,
  re-verified 2026-11-21 ([04-pdf-download.md](04-pdf-download.md)).
- Approved by user on 2026-11-19 (direct answer): six-platform file packages behind core interfaces (F14). The run
  PDF is now downloaded and saved; the export link can be opened.

Before 2026-11-19 no business rule had been confirmed by the user. Every rule used comes from the .NET code (the source of
truth); where the UX spec and the API disagree, the API was followed and the difference is listed as an open
question in the stage docs.

## Progress log
- 2026-11-11: Logic, UI and Wiring built; logic tests written.
- 2026-11-12: 01-ui.md and 03-wiring.md written; controller, page and View tests added; action controllers now
  refresh the run or deduction list after an invalid-state or business-rule failure.
- 2026-11-12 (verify step): codegen ran; 12 analyzer issues and 16 failing tests fixed in payroll paths;
  `flutter analyze lib/features/payroll test/features/payroll` → `No issues found!`; `flutter test test/features/payroll`
  → `+256: All tests passed!`. Web/windows builds not run. Money approval (Q1) still outstanding.

- 2026-11-14 (re-verify step): codegen `wrote 0 outputs`; format `0 changed`; analyze on payroll paths → `No issues found!`;
  `flutter test test/features/payroll` → `+256: All tests passed!`. No fixes needed. Money approval (Q1) still outstanding.

- 2026-11-16 (review findings): R1 valid, fixed: "Payroll PDF" on the run detail creates the run PDF through
  `POST /exports` (`reportType: PayrollRun`) and shows the signed link. R2 valid, not fixable inside payroll: the
  wiring doc's "load fresh when opened" claim was wrong and is corrected; recorded as a known stale-data defect.
  Codegen → `wrote 0 outputs` (final run); format `0 changed`; analyze on payroll paths → `No issues found!`;
  `flutter test test/features/payroll` → `00:29 +276: All tests passed!`.

## Known gaps
- R2 stale data: after mark-paid, an already-open project workspace (Projects branch kept alive by
  `StatefulShellRoute.indexedStack`) keeps showing the project ledger without the new labour debit until refreshed.
  Needs a `core/` ledger revision signal watched by projects (03-wiring.md follow-ups).
- ~~The run PDF link is copied, not opened.~~ 2026-11-21: "Download PDF" saves `GET /payroll/runs/{runId}/pdf`;
  the "PDF link" result has "Open link" (verified 2026-11-21).
- ~~Money approval Q1.~~ Approved by user on 2026-11-19 (direct answer).
- Cross-feature invalidation (cashbook, project ledger, employee advances) after a payment is marked paid: see R2
  above.
- 2026-11-21: money approval recorded (user decision 2, 2026-11-19); money rules re-verified against
  `PayrollService.cs` with no change needed; "Download PDF" (`GET /payroll/runs/{runId}/pdf` through F14
  `FileDownloader`) and "Open link" on the export result built with tests. Verified 2026-11-21: analyze `No issues found!`, payroll + quotations tests all passing (two load timeouts passed on rerun).
