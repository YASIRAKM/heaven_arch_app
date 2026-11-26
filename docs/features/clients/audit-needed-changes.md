# Clients: Needed Changes

**Module:** `lib/features/clients/`, `test/features/clients/`, `docs/features/clients/`

## 1. Functional & Wiring Polish
1. **Watch `DataTopic.clients` / `ledgerRevisionProvider` in `ActiveClientCountController` (`clients_list_controller.dart:28-36`):**
   - Local mutations invalidate it explicitly, but external mutations do not trigger automatic refresh.
2. **Global search integration (`clients_page.dart:65-85`):**
   - `ClientsPage` does not watch `globalSearchControllerProvider` (unlike `QuotationsListPage:45`). Decide whether shell search should filter `ClientsPage` or remain separate (`clients/README.md:38`).

## 2. Stale Documentation
- Update `docs/features/clients/README.md:15,31-32` and `03-wiring.md:128,173-177,242-250`:
  - Remove outdated claims that `clients` still imports `projects/presentation/` (fixed in F15 via `feature_bindings.dart:19-21`), that `ProjectFormController.create` does not refresh client profile/directory (fixed via `ledgerRevisionProvider`), and that `ClientsQueryKeys` still need moving to `routes.dart` (`routes.dart:174-178` already has them).

## 3. Open Product / API Questions (React UX §4.1 vs `.NET` API)
1. **Remaining project credit & owned-projects totals:** `ClientDto` (`ClientContracts.cs:7-17`) omits aggregate remaining credit, per-owned-project credit, and owned-projects count across active clients.
2. **Status & filter gaps:** `ClientDto` has only `bool IsArchived` — no `"On hold"` status and no `"Archived only"` filter.
3. **Email search (`ClientService.cs:31`):** `GET /clients?search=` searches `Name`, `Place`, and `Phone`, not `Email` (UX §4.1 asks for email search).
4. **Primary contact & unarchive:** `ClientDto` has no separate `"Primary contact"` field and there is no unarchive endpoint.
