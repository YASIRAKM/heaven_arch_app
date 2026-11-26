# Bills review

**React source:** `../workledger-operations/src/data/modules.ts` (`bills`), `src/components/ModulePage.tsx`
(`getRowActions('bills')`, vendor statement and project workspace handoffs, `isElevatedAction`),
`src/components/ModuleExtras.tsx` (`BillReviewPreview`), UX spec §4.9, Journey B, §8, §10 "Bills review and posting"
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/MaterialBills/`,
`src/HeavenArchitecture.Api/Controllers/MaterialBillsController.cs`
**Flutter:** `lib/features/bills/` (presentation only; the logic is the materials feature's, see below)

| Stage | Status | Doc |
|---|---|---|
| UI | Verified 2026-11-14 | [01-ui.md](01-ui.md) |
| Logic | Verified 2026-11-14: reuses `lib/features/materials` domain and `di/`; no new logic files | [02-logic.md](02-logic.md) |
| Wiring | Verified 2026-11-14; posting, returns and voiding a posted bill are not offered, awaiting the user's explicit approval | [03-wiring.md](03-wiring.md) |
| Ledger actions and attachments (phase 2) | Verified 2026-11-21 (scoped analyze and tests) | [04-ledger-actions.md](04-ledger-actions.md) |

## Decisions
- 2026-11-12: Bills review and Materials & bills use the same API (`/material-bills`). The logic lives once, in
  `lib/features/materials/` (domain, data, `di/materials_providers.dart`); this feature imports that domain and the
  `di/` providers, which expose domain types only. Duplicating the data layer was rejected (two copies of the money
  model to keep in step); moving it to `core/` or a new feature is outside this module's file ownership. Follow-up.
- 2026-11-12: money and ledger writes (post, void a posted bill, returns) are not offered: `workflow.md` requires the
  user's own approval naming money or ledger work, and the pre-approval came only from the workflow's task text.
- 2026-11-12: a Site Supervisor may mark a draft reviewed, because the API allows it (`SiteWork`), although UX §4.9 says
  supervisors have no review authority (Q2).

- 2026-11-21: post with the confirmed net, returns and void of a posted bill approved by user on 2026-11-19 (direct
  answer), decision 2, and built; attachments upload through F14. See [04-ledger-actions.md](04-ledger-actions.md).

## Known gaps
- No money totals in the header ("Net bills this month", "Vendor payable"): no aggregate endpoint (Q4).
- Source file preview: attachments are listed by name only; opening one needs a signed link and a launcher (Q9).
- "Review next bill" opens the first draft in the server's order (newest bill date first); no reviewer assignment
  exists in the API (Q5).
