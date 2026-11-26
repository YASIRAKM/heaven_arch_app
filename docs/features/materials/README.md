# Materials & bills

**React source:** `../workledger-operations/src/data/modules.ts` (`materials`), `src/components/ModulePage.tsx`
(`getRowActions('materials')`, "Continue bill review" handoff), `src/components/ModuleExtras.tsx` (`BillReviewPreview`),
`src/components/ProjectWorkspace.tsx` ("Add material bill" form), UX spec §4.5, Journey B, §6, §8, §10 "Materials and
bill capture"
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/MaterialBills/`,
`Features/Captures/`, `src/HeavenArchitecture.Api/Controllers/MaterialBillsController.cs`, `CapturesController.cs`,
`src/HeavenArchitecture.Domain/Calculations/MaterialBillCalculator.cs`
**Flutter:** `lib/features/materials/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified 2026-11-14 | [01-ui.md](01-ui.md) |
| Logic | Verified 2026-11-14; money/ledger use cases built but not offered, awaiting the user's explicit approval | [02-logic.md](02-logic.md) |
| Wiring | Verified 2026-11-14; money/ledger actions not offered, awaiting the user's explicit approval | [03-wiring.md](03-wiring.md) |
| Ledger actions and file capture (phase 2) | Verified 2026-11-21 (scoped analyze and tests) | [04-ledger-actions-and-uploads.md](04-ledger-actions-and-uploads.md) |

## Decisions
- 2026-11-11: the material bill and capture logic lives in this feature and is wired in
  `lib/features/materials/di/materials_providers.dart`, because the Bills review feature (`lib/features/bills/`) uses
  the same API (`/material-bills`) and may not import another feature's `data/`. Bills imports this feature's domain
  and the `di/` providers, which expose domain types only. See [02-logic.md](02-logic.md), "Shared logic".
- 2026-11-12: money and ledger writes (post a bill, void a posted bill, record a return, confirm a capture) are not
  offered in the UI. `workflow.md` requires the user's own approval naming money or ledger work; the pre-approval in
  the orchestrating workflow's task text is script output, not the user's words. The tracker applied the same reading
  to auth on 2026-11-11, and cashbook, settlement and vendors did the same for money.
- 2026-11-12: the API is the source of truth. A Site Supervisor may review a draft bill (`POST /material-bills/{id}/review`
  is `SiteWork`), although UX §4.9 says supervisors have no review authority. Recorded as open question Q2.

- 2026-11-21: money and ledger writes approved by user on 2026-11-19 (direct answer), decision 2. Post, void posted,
  returns and capture confirm are now offered to Owner/Administrator; photo/PDF capture and bill attachments use F14's
  `FilePickerService`. See [04-ledger-actions-and-uploads.md](04-ledger-actions-and-uploads.md).

## Known gaps
- No money totals in the header ("Net bills"): the API has no aggregate endpoint (Q4).
- Expense captures are listed but not reviewed or confirmed here; confirming one needs a cash account choice (Q6,
  tracker B6). Confirm stays disabled for them with that reason.
- The project workspace "Bills" tab belongs to the projects feature.
