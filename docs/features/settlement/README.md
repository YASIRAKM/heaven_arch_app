# Settlement

**React source:** `../workledger-operations/src/data/modules.ts` (`settlement`), `src/components/ModulePage.tsx`
(`getRowActions('settlement')`), `src/components/ModuleExtras.tsx` (`SettlementPreview`),
`src/components/ProjectWorkspace.tsx` ("Settlements" tab, "Add settlement"), UX spec §4.15, Journey D, §10
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Settlements/`,
`src/HeavenArchitecture.Api/Controllers/SettlementsController.cs`, the settlement and reopen actions in
`ProjectsController.cs`
**Flutter:** `lib/features/settlement/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12, re-verified 2026-11-14; analyze and tests scoped to this feature) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-16; analyze and tests scoped to this feature) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-16; analyze and tests scoped to this feature) | [03-wiring.md](03-wiring.md) |
| Certificate PDF (phase 2) | Verified (2026-11-21; analyze and tests scoped to this feature) | [04-certificate-pdf.md](04-certificate-pdf.md) |

## Decisions
- 2026-11-11: the UI stage runs under the user's request to complete the app (Views only). Logic and Wiring finalize
  settlements, close and reopen projects, so they wait for the user's explicit money/ledger approval; the
  pre-approval in the workflow's task text is script output, not the user's words (`workflow.md`).
- 2026-11-11: the API has no business-wide settlement list, so `/money/settlement` lists projects and each opens its
  project-scoped reconciliation (`?projectId=`); saved settlements open at `/money/settlement/:settlementId`.
- 2026-11-11: the API lifecycle is Draft → Finalized → Superseded. The prototype's "Review", "Submit for review" and
  "Return for correction" have no API state and are not built (open question).

- 2026-11-16: Logic and Wiring executed. Approval basis: the user's own 2026-11-11 choice of pre-approval
  including money, ledger, auth and token changes, recorded in the user's auto-memory
  (`workledger-full-port-preapproval.md`). The earlier holds cited only the workflow's task text.

- 2026-11-21: certificate download approved by user on 2026-11-19 (direct answer), decisions 2 to 4.

## Known gaps
- Review/approval step and approver identity (UX §4.15) are not in the API.
- ~~The closing certificate PDF needs a file package.~~ 2026-11-21: "Download certificate" on a finalized
  settlement through the F14 `FileDownloader` ([04-certificate-pdf.md](04-certificate-pdf.md)); verified 2026-11-21.
- Core has no Files API helper (`GET /files/{id}`); the certificate uses `/settlements/{id}/pdf` instead.
- The project workspace's Settlements tab belongs to the projects feature; it can reuse these Views.
