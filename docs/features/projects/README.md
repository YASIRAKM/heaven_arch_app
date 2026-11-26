# Projects

**React source:** `../workledger-operations/src/data/modules.ts` (`modules.projects`),
`src/components/ModulePage.tsx` (projects branches), `src/components/ProjectWorkspace.tsx`,
`src/app/App.tsx` (`/projects`, `/projects/workspace[/:tab]`, `/projects/:projectId/workspace[/:tab]`)
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Projects/`
(`ProjectContracts.cs`, `ProjectService.cs`), `docs/api/endpoints.md` §6.2 Projects
**Flutter:** `lib/features/projects/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (2026-11-14) | [01-ui.md](01-ui.md) |
| Logic | Verified (2026-11-14) | [02-logic.md](02-logic.md) |
| Wiring | Verified (2026-11-14) | [03-wiring.md](03-wiring.md) |
| Plan files, ledger export, workspace links | Verified 2026-11-21 (feature-scoped analyze clean, 178 tests pass; live API check outstanding) | [04-files-export-links.md](04-files-export-links.md) |

## Decisions
- 2026-11-12: the API is the source of truth where the prototype differs (no "Closed" status in the form,
  no "Remaining credit" list column because `ProjectDto` has no balance; see 01-ui.md).
- Approval: the orchestrating workflow's task text states the user pre-approved all stages on 2026-11-11,
  including money, ledger, auth and token changes. The user's own message for this run was "continue". See each
  stage's Approval section.

## Known gaps
- ~~Plan upload and opening a plan file.~~ Built in stage 4 (2026-11-21) on the F14 file services; verified 2026-11-21 (feature scope).
- Project list is not grouped by client (UX §4.2); the API lists projects flat and paged. A client filter
  (`clientId` in the URL) narrows it instead.
- `test/app/app_test.dart` (foundation, not owned here) still expects `ModulePlaceholderPage` on the projects
  paths; it needs updating centrally.
