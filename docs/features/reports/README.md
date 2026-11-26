# Reports & exports

**React source:** `../workledger-operations/src/data/modules.ts` (`reports`), `src/components/ModulePage.tsx`
(`getRowActions` and the `isReportScope` filter branch for `reports`), `src/components/ModuleExtras.tsx`
(`ReportsPreview`), `src/app/App.tsx` (`/money/reports`), `docs/WorkLedger-Complete-UX-Flow.md` §4.14 and the
"Reports and exports" checklist.
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Reports/`,
`../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Exports/`,
`../HeavenArchitecture/src/HeavenArchitecture.Api/Controllers/ReportsController.cs` (Reports, Exports and Shares
controllers).
**Flutter:** `lib/features/reports/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified 2026-11-14, re-verified 2026-11-17 | [01-ui.md](01-ui.md) |
| Logic | Verified 2026-11-14, re-verified 2026-11-17 | [02-logic.md](02-logic.md) |
| Wiring | Verified 2026-11-14, re-verified 2026-11-17 | [03-wiring.md](03-wiring.md) |

All three stages were planned and reviewed on 2026-11-11 and executed on 2026-11-11 and 2026-11-12 (the second run
added the list views, preview, dialogs, pages, routes and every test) under the user's pre-approval. Codegen, analyze,
tests and builds run in a separate serialized step. That step ran on 2026-11-14: codegen clean, format 0 changed,
`flutter analyze` on the feature paths reported no issues and `flutter test test/features/reports` passed all 208
tests. Web and Windows builds were not run in that step.

On 2026-11-17 three review findings were checked and recorded in the stage docs (R1 client scope and R2 picker
search and archived records: fixed; R3 tracker row: outside ownership, follow-up). Re-verified the same day: codegen
without errors, format 0 changed, `flutter analyze lib/features/reports test/features/reports` no issues,
`flutter test test/features/reports` passed all 220 tests. Builds still not run.

## Decisions
- 2026-11-11: pre-approved by user on 2026-11-11 (incl. money/auth). Covers all three stages.
- The API is the source of truth for which report families exist. The catalogue shows the seven families the API
  serves (`/reports/*`). UX families with no endpoint are not shown (see Known gaps).
- One route, `/money/reports`. The catalogue, export history, share links and every preview are selected with query
  parameters (`view`, `report`, `from`, `to`, `projectId`, `clientId`, `vendorId`, `employeeId`, `vehicleId`,
  `accountId`), so each survives a web refresh and can be shared as a link.
- Reports never offer approve, post, pay, settle or reopen. The only writes are export creation, share creation and
  share revocation.

## Known gaps
- No endpoint for these UX families: quotations/variations, material purchases/returns, attendance (alone),
  expenses/assets, receivables. They are not shown. Open question in [02-logic.md](02-logic.md).
- Download and share links are shown and can be copied; they are not opened in a browser or saved to disk, because
  `url_launcher` (or an equivalent) is not a dependency and `pubspec.yaml` is outside this feature's ownership.
- Pickers load the first 200 matches (the API's maximum page size) and send typed text to the server as `search`,
  so any record can be found; when more match, the picker says so. Archived clients, projects and vendors are
  included and marked. Cash accounts are read whole (that endpoint has no paging or search).
- No report endpoint takes a client. On P&L and vehicles the client only narrows the project picker; a warning says
  the figures are business-wide or cover every project until a project is chosen.
- The Reports row in `docs/features/README.md` still reads Not started; the tracker is outside this feature's file
  ownership and the update is listed as a follow-up in [03-wiring.md](03-wiring.md).
- The Quotation, Settlement and PayrollRun export types are modelled in the logic layer but belong to the
  quotations, settlement and payroll modules' screens.
