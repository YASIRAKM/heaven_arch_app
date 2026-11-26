# Bills review: Logic

**Status:** Verified 2026-11-14. No new logic files: this module reuses the materials feature's logic.
**Started:** 2026-11-12

## 1. Plan

### Goal
Give Bills review the material bill reads and the review, post, void and return writes, without a second copy of the
`/material-bills` data layer.

### Sources
- `../HeavenArchitecture/docs/api/endpoints.md` §6.3 "Material Bills", §4 (posting rules, lifecycles).
- `MaterialBillContracts.cs`, `MaterialBillService.cs`, `MaterialBillsController.cs`.
- This repo: [../materials/02-logic.md](../materials/02-logic.md) (full endpoint table, error codes, transitions,
  rule classification), `lib/features/materials/di/materials_providers.dart`, `.claude/rules/architecture.md`
  ("Cross-feature use: import another feature's domain only ... If two features share a lot, move the shared part into
  `core/` or a new feature").

### Scope
- In scope: the endpoints Bills review needs, all already in the materials logic:
  `GET /material-bills` (queue, counts), `GET /material-bills/{id}` (detail), `POST .../review`, `POST .../void`
  (unposted only), and for later approval `POST .../post` (idempotent) and `POST .../returns` (idempotent).
- Out of scope: any new entity, model, data source or repository.

### Design
**Shared logic.** Bills presentation imports:
- materials domain types: `MaterialBill`, `MaterialBillStatus`, `MaterialBillQuery`, `CaptureMode`,
  `VoidMaterialBillParams`;
- materials `di/materials_providers.dart`: `getMaterialBillsProvider`, `getMaterialBillProvider`,
  `reviewMaterialBillProvider`, `voidMaterialBillProvider`, `materialBillRepositoryProvider` (tests override it), and
  `materialBillsRevisionProvider`.

It never names a concrete `data/` class. The strict reading of `architecture.md` allows only another feature's
domain; `di/` is wiring that returns domain abstractions. The alternatives were a duplicated data layer for the same
endpoints (two money models to keep in step) or moving the logic to `core/` or a new feature (outside this run's file
ownership). Recorded as a finding and a follow-up.

**Transitions this module drives** (role per `Access`):
| From | Action | To | Role | This build |
|---|---|---|---|---|
| Draft | review | Reviewed | O, A, S | offered |
| Draft, Reviewed | edit (in Materials) | Draft | O, A, S | offered via handoff |
| Draft, Reviewed | void | Voided, no ledger effect | O, A | offered |
| Draft, Reviewed | post with confirmed net | Posted | O, A | **not offered (Q1)** |
| Posted | void | Voided with reversals | O, A | **not offered (Q1)** |
| Posted | return | Posted, returns recorded | O, A | **not offered (Q1)** |

### Files
None in `lib/features/bills/domain` or `data`.

### Tests
Covered by the materials logic tests (use cases, models, data sources, repositories, calculator).

### Dependencies
Materials Logic (Verified 2026-11-14).

### Risks and open questions
- **Q1**: the user's approval naming money/ledger work for post, void posted and returns. Suggested reply: "Approved:
  materials and bills money/ledger actions (post, void posted, returns, capture confirm)."
- Architecture: cross-feature import of `materials/di/` (see Design).

## 2. Review

**Reviewed by:** Claude on 2026-11-12 (self-review).

### Checklist
Common:
- [x] Every source was re-read, not assumed
- [x] Nothing in scope is missing from the sources, and nothing is invented
- [x] Unspecified rules are questions, not guesses
- [ ] Fits `architecture.md`, `solid.md` and `riverpod.md`: one deviation, the `materials/di/` import (see Design)
- [x] Works on compact, medium and expanded, and on web
- [x] Test plan covers every required kind in `testing.md`

Logic:
- [x] Types match `openapi.json` and a real payload in `api-examples.json` (materials tests)
- [x] Money, quantity and rate use `Decimal`
- [x] No server-owned rule is reimplemented
- [x] Each error code the endpoints can return is handled
- [x] Idempotent writes identified from `endpoints.md` (post, returns)
- [x] Any ported calculator has C#-generated parity values (not used by this module)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| Same endpoints as materials | High | Reuse, no duplicate data layer |
| Importing `materials/di/` is wiring, not domain | Medium | Accepted with reasons; follow-up to extract a shared feature |
| Post, void posted and returns are money/ledger writes | High | Not offered; Q1 |

### Approval
Non-money scope: as in [../materials/02-logic.md](../materials/02-logic.md). The workflow task text's "pre-approved by
user on 2026-11-11 (incl. money/auth)" is script output; money/ledger actions are **not treated as approved** (Q1).

## 3. Execution

### Changes
None in this stage (no bills domain or data files). The read and write providers are in the Wiring stage.

### Deviations from plan
None.

### Verification
| Check | Result |
|---|---|
| Format | Pass: `Formatted 208 files (0 changed)` on the final run |
| `flutter analyze` | Pass: `No issues found! (ran in 5.1s)` for `lib/features/{materials,bills}` and `test/features/{materials,bills}` |
| Architecture boundaries | Pass, with the documented exception: bills imports `lib/features/materials/di/materials_providers.dart` (2 files). Otherwise no `/data/` import in `pages/` or `widgets/`, no `dart:io`, `print(`/`debugPrint(`, concrete plugin constructors, `TODO` or `UnimplementedError` in `lib/features/bills` |
| `flutter test` | Pass. `flutter test test/features/bills`: `00:03 +25: All tests passed!` (first run: 2 failures, fixed, see below) |
| `flutter build web` | Not run: this step ran per-feature analyze and tests only; a whole-app build depends on features other agents are editing now |
| `flutter build windows` | Not run: same reason as web |
| iOS and macOS | Not verified: cannot build on Windows |

Verify step run 2026-11-14 (commands from `C:\Users\yasir\projects\heavens_architecture`):
- `C:\flutter\bin\dart.bat run build_runner build --force-jit`: first run `wrote 0 outputs` (all parts present); after the retry change below `Built with build_runner/jit in 27s; wrote 27 outputs.`
- `C:\flutter\bin\dart.bat format lib/features/materials lib/features/bills test/features/materials test/features/bills`: final `Formatted 208 files (0 changed)`.
- `flutter analyze lib/features/materials test/features/materials lib/features/bills test/features/bills`: first run 26 `info` lints (6 in bills paths, none errors); final `No issues found! (ran in 5.1s)`.
- `flutter test test/features/bills`: final `00:03 +25: All tests passed!`.

Fixes made in the verify step (small corrections inside the approved scope):
1. Lints: `dart fix --apply` (null-aware element in `bill_returns_card.dart`); cascades for `container()..listen(...)` in `bills_providers_test.dart`.
2. Riverpod 3 retries a failed provider by default, so `billsPage(null).future` never completed with the 404 in the "loading to the failure" test (`disposed during loading state`), and in the app a 403/404/rate limit would be retried automatically, against `wiring.md`. `billsPage`, `billsMetrics` and `billDetail` now use `@Riverpod(retry: noBillsRetry)` (defined in `presentation/providers/bills_mutation_state.dart`).
3. Page test: at 400 px the queue rows are built lazily below the metrics and flow panel, so the compact test now scrolls to the row (`scrollUntilVisible`) and checks no exception.

### Follow-ups
- Extract the material bill logic into a shared feature used by both modules.
- Q1.
