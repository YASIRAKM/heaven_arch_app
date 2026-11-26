# Quotations

**React source:** `../workledger-operations/src/data/modules.ts` (`quotations`), `src/components/ModulePage.tsx`
(`getRowActions` `quotations` branch, open-project-workspace handoff), `src/components/ModuleExtras.tsx`
(`QuotationPreview`), `src/components/ProjectWorkspace.tsx` (`quotations` tab, "Add quotation"),
`docs/WorkLedger-Complete-UX-Flow.md` §4.8, Journey A, §7 "Quotation totals", §10 checklist
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Quotations/`
(`QuotationContracts.cs`, `QuotationService.cs`), `src/HeavenArchitecture.Api/Controllers/QuotationsController.cs`,
`ProjectsController.cs` (project-scoped list and create), `src/HeavenArchitecture.Domain/Calculations/QuotationCalculator.cs`
**Flutter:** `lib/features/quotations/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-12) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-12) | [03-wiring.md](03-wiring.md) |
| PDF download + approval record (phase 2) | Verified 2026-11-21 (analyze + tests for feature paths) | [04-pdf-download.md](04-pdf-download.md) |

## Decisions
- Approved by user on 2026-11-19 (direct answer): money/ledger approval confirmed for quotation approval. Approve is
  built and offered to Owner/Administrator on Submitted versions; rules re-verified against `QuotationService.cs` on
  2026-11-21 ([04-pdf-download.md](04-pdf-download.md)).
- Approved by user on 2026-11-19 (direct answer): six-platform file packages behind core interfaces (F14), used for
  the quotation PDF download.
- 2026-11-11: all three stages pre-approved by the user, including money, ledger, auth and token changes
  ("pre-approved by user on 2026-11-11 (incl. money/auth)"). Review still ran and is recorded in each stage doc.
- 2026-11-11: the API has **no cross-project quotation list** (`GET /quotations` does not exist; only
  `GET /projects/{projectId}/quotations`). The Money list therefore starts by selecting a project (UX §4.8 "Money start
  selects client-owned project"), keeps the selected project in the URL (`?projectId=`), and lists that project's
  quotations. No N+1 fan-out over every project.
- 2026-11-11: create and edit use a full builder dialog with phases and numbered lines, not the React flat form
  (UX §4.8 wins over `modules.ts` `formFields`). "Revision" is server-owned (`version`) and is not an input.
- 2026-11-12: "Open project workspace" from a quotation goes to the workspace `quotations` tab (React used `ledger`)
  with a return link, per UX §2.
- 2026-11-11: builder totals are a labelled **preview** ported from `QuotationCalculator.Calculate`; saved figures always
  come from the server response.

## Known gaps
- ~~Quotation PDF not offered.~~ 2026-11-21: "Download PDF" on the detail saves `GET /quotations/{id}/pdf` through
  the F14 `FileDownloader` for any member (verified 2026-11-21).
- The approver is shown only as "Recorded" because the DTO carries `approvedByUserId` only, with no name.
- The Project workspace "Quotations" tab and its "Add quotation" quick action belong to the `projects` feature. It can
  hand off to `/money/quotations?projectId=<id>` with a return link, which this feature honours.
- "Approved this month" (React metric) is shown as "Approved in force": the list DTO cannot support a month boundary
  truthfully (01-ui.md Q5).
- React's "Return for correction" has no endpoint; the port offers Reject (reason required) then Revise (01-ui.md Q6).
- Approving changes project credit shown by `projects`, `clients` and `reports`. The shell keeps other branches
  mounted (`StatefulShellRoute.indexedStack`), so those screens are not refreshed from here; the project workspace
  refreshes itself when shown again, the others need a shared signal in `core/` (03-wiring.md review R1, follow-up).
- 2026-11-16: a closed project is read through `GET /projects/{projectId}`; Create, Edit, Approve and Revise are shown
  disabled with a reason on it (03-wiring.md review R3).
- No sign-in guard yet (Auth Wiring not built). Without a session the role is `null`, so every write action is hidden
  and reads fail with the server's 401 message.
- 2026-11-21: Auth Wiring has since landed (F5, 2026-11-19); the note above is historical.
