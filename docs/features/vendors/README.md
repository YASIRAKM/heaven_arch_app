# Vendors

**React source:** `../workledger-operations/src/data/modules.ts` (`vendors` entry), `src/components/ModulePage.tsx`
(`getRowActions` case `vendors`, `handleDrawerAction`), `docs/WorkLedger-Complete-UX-Flow.md` §4.11 and the
"Vendors and supplier statements" checklist
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vendors/`
(`VendorContracts.cs`, `VendorService.cs`), `src/HeavenArchitecture.Api/Controllers/VendorsController.cs`,
`docs/api/endpoints.md` §6.3 "Vendors"
**Flutter:** `lib/features/vendors/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified 2026-11-21 (scoped: codegen, format, analyze, tests, boundary checks; builds and live API not run): record payment and opening balance. Earlier scope verified 2026-11-14 | [01-ui.md](01-ui.md) |
| Logic | Verified 2026-11-21 (scoped: codegen, format, analyze, tests, boundary checks; builds and live API not run): record payment and opening balance. Earlier scope verified 2026-11-14 | [02-logic.md](02-logic.md) |
| Wiring | Verified 2026-11-21 (scoped: codegen, format, analyze, tests, boundary checks; builds and live API not run): record payment and opening balance. Earlier scope verified 2026-11-14 | [03-wiring.md](03-wiring.md) |

## Decisions
- 2026-11-11: all three stages pre-approved by the user, including money, ledger, auth and token changes
  ("pre-approved by user on 2026-11-11 (incl. money/auth)"). Plan and Review are still recorded in each stage doc.
- The .NET API is the source of truth. Where the prototype shows something the Vendors API cannot back (an
  "On hold" status, a business-wide payable total, "payments this month"), the control is left out and the gap is
  recorded as an open question, not invented.
- 2026-11-19: **Approved by user on 2026-11-19 (direct answer)**: money/ledger approval confirmed for vendors (record
  payment, opening balance), to be built faithfully to the .NET rules. Built on 2026-11-21 (each stage doc §4).

## Known gaps
- Open questions (see 01-ui.md §1 "Risks and open questions"): "On hold" vendor status, directory payable total
  and "payments this month" metrics, project attribution on a payment, category filter catalogue, restoring an
  archived vendor.
- **Money-blocking (API defect, 02-logic.md §4.1 Q1 and §5.2 Q5):** a second opening-balance correction double
  counts on the server. `UpdateAsync` reverses only the original entry and posts each correction under a fresh source
  id. Edit vendor now warns when a correction already exists, but it does not block the change. The decision (an API
  fix, and whether to make the fields read-only after one correction) is with the user and the API owner.
- Vendor payments have no void endpoint, and Record payment starts from the vendor detail, not from a vendor picker
  in the directory (open questions).
- Live API not checked; web, Windows and full-project builds were not run in the vendors verify steps.

## History
- Verify step 2026-11-12: codegen, format, `flutter analyze` (vendors paths: No issues found!) and
  `flutter test test/features/vendors` (91 passed) pass. Re-run after review fixes the same day: 95 passed.
- 2026-11-12 to 2026-11-14: record payment, cash-account lookup and opening balance were held back while the money
  approval came only from script text. Superseded: the user approved them directly on 2026-11-19, and they were
  built on 2026-11-21.
- Verify re-run 2026-11-14: codegen (0 outputs), format (73 files, 0 changed), analyze (vendors paths) No issues
  found!, `flutter test test/features/vendors` `+95: All tests passed!`.
- 2026-11-21: record vendor payment (`POST vendors/{id}/payments`, Idempotency-Key, "Paid from" account lookup via
  `GET cash-accounts`) and opening balance entry and correction built end to end with tests.
- Verify step 2026-11-21: codegen (`wrote 4 outputs`), format (101 files, 0 changed). The first analyze found 2 lint
  infos, which were fixed. Re-run `flutter analyze lib/features/vendors test/features/vendors` No issues found!,
  `flutter test test/features/vendors` `+160: All tests passed!`, boundary script `PASS` (exit 0).
- Review round 2026-11-21 (02-logic.md §5): two findings verified. The Edit vendor note no longer promises a
  reversal the server does not make, and it warns after an earlier correction. This README was corrected (a stale
  sign-in-guard statement, the "Feature incomplete" and "pending verify" entries). The tracker is not owned by this
  task, so its update is a follow-up. Verify after: codegen (`wrote 22 outputs`, project-wide), format (101 files,
  0 changed), analyze (vendors paths) No issues found!, `flutter test test/features/vendors` `+171: All tests
  passed!`, boundary script `PASS` (exit 0).