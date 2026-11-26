# Clients

**React source:** `../workledger-operations/src/data/modules.ts` (`clients`), `src/components/ModulePage.tsx`
(`ModuleDataPage` with `moduleKey === 'clients'`, `ClientProfile`), `src/app/App.tsx` (`/clients`, `/clients/:clientId`),
`docs/WorkLedger-Complete-UX-Flow.md` §4.1, §5 Journey A, §10 Clients checklist.
**API source:** `../HeavenArchitecture/src/HeavenArchitecture.Application/Features/Clients/` (`ClientContracts.cs`,
`ClientService.cs`), `src/HeavenArchitecture.Api/Controllers/ClientsController.cs`, and the project endpoints it hosts
(`Features/Projects/ProjectContracts.cs`, `ProjectService.cs`).
**Flutter:** `lib/features/clients/`

| Stage | Status | Doc |
|---|---|---|
| UI | Verified (scoped checks; whole app re-checked 2026-11-18) | [01-ui.md](01-ui.md) |
| Logic | Verified (scoped checks; whole app re-checked 2026-11-18) | [02-logic.md](02-logic.md) |
| Wiring | Verified (scoped checks; whole app re-checked 2026-11-18); cross-feature presentation imports of Projects remain (finding 2) | [03-wiring.md](03-wiring.md) |

All three stages were pre-approved by the user on 2026-11-11 (incl. money/auth). Updated 2026-11-18 to match the
stage docs, which record passing analyze and test runs.

## Decisions
- 2026-11-11: the .NET API is the source of truth. Where the prototype shows something the API does not have
  (client status "On hold", "Primary contact", per-client remaining credit, email search), the UI follows the API and
  the gap is recorded below, not invented.
- 2026-11-11: "Archive client" calls `DELETE /clients/{id}`, which archives a client with project history and deletes
  one without. The confirmation says so, and the result decides where the user lands.

- 2026-11-12: a client's projects (list and create) use the Projects domain and form; Clients keeps no copy of
  `ProjectDto` or `ProjectRequest`. After a create from a profile, the Projects list and status counts refresh too.

## Known gaps
- Creating a project from the Projects module does not yet refresh the client profile, its owned projects or the
  directory's Projects column: that change belongs to the Projects feature (`ProjectFormController.create`).
- Remaining project credit (list column, list metric, profile metric, per-project credit) is not shown: no Clients
  endpoint returns it, and computing it from per-project balances would reimplement a server roll-up. Open question.
- "Owned projects" total across active clients (list metric) is not shown: no endpoint returns it. Open question.
- Client status "On hold" does not exist in the API (`ClientDto` has only `isArchived`). Not offered. Open question.
- There is no unarchive endpoint; an archived client stays read-only.
- The shell's global search is not combined with the list search (server search is a single `search` string).
</content>
</invoke>
