# Fleet & vehicles

**React source:** `../workledger-operations/src/data/modules.ts` (`fleet`), `src/components/ModulePage.tsx` (generic
`ModuleDataPage`, no `fleet` branch), `src/app/App.tsx` (`/operations/fleet`). `ModuleExtras.tsx` and
`ProjectWorkspace.tsx` have no fleet branch.
**UX spec:** `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md` §4.6, §6, §7, §8, §10 "Fleet and vehicles"
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Vehicles/` (`VehicleContracts.cs`,
`VehicleService.cs`), `Api/Controllers/OperationsControllers.cs` (`VehiclesController`), `Features/Reports/`
(`VehicleReportDto`)
**Flutter:** `lib/features/fleet/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-12, re-verified 2026-11-14) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-12, re-verified 2026-11-14) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-12, re-verified 2026-11-14) | [03-wiring.md](03-wiring.md) |

All three stages were pre-approved by the user on 2026-11-11, including money changes. Codegen, format, analyze (feature paths), boundary greps and `flutter test test/features/fleet` passed in the
verify step on 2026-11-12; see each stage doc. Web and Windows builds, a live API check and a fidelity check were not run.

## Decisions
- 2026-11-11: pre-approved by user (incl. money/auth). No business rule was decided beyond the .NET code; see each stage
  doc's open questions.
- Access follows the API: every `/vehicles` endpoint and `GET /reports/vehicles` is Owner/Administrator
  (`ManageOperations`). The shell already hides the module from Site Supervisors and Viewers (F11).

## Known gaps
- Attachments on entries (`attachmentId`) are kept on correction but cannot be added: the upload flow belongs to the
  Files API and has no module plan yet.
- The operator is a free-text name; linking an employee (`operatorEmployeeId`) needs a people-domain picker. An existing
  link is preserved on edit.
- Open questions are listed in [03-wiring.md](03-wiring.md#risks-and-open-questions).
