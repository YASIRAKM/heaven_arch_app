---
trigger: always_on
description: "Mandatory plan, review, execute, verify, and document workflow policy for all changes in Heavens Architecture."
---
# Workflow policy: plan, review, execute

Every change to `lib/`, `test/`, `pubspec.yaml` or platform folders follows this order. No exceptions
for size: a small change gets a short plan, not a skipped one. The order exists because the source
systems are large and money-handling, and a wrong assumption is far cheaper to catch in a document
than after six layers of code and tests depend on it.

| Step | What happens | Exit condition |
|---|---|---|
| 1. Plan | Read the sources, then write the plan. Change nothing in `lib/` or `test/`. | Plan section complete, every source file and endpoint cited |
| 2. Review | Check the plan against the sources and the checklist. Present findings. | User approved, approval recorded |
| 3. Execute | Build only what the plan lists. | Scope complete |
| 4. Verify | Run `codegen` skill if needed, then `verify` skill. | `verify` passes, or failures are reported as failures |
| 5. Document | Fill in the stage doc and the tracker. | Docs match what was actually built |

## Approval
- Stop after Review and wait. Do not start Execute in the same turn as the plan.
- A user can pre-approve ("plan, review and build it without stopping"). Review still runs and is
  still recorded; only the wait is skipped. Pre-approval covers that stage of that feature only.
- Any money, ledger, auth or token change needs explicit approval. Pre-approval does not cover it
  unless the user named it.

## Changing course during Execute
- Small correction inside the approved scope: carry on and log it under Deviations.
- New endpoint, new screen, new dependency, a change to `core/`, or a plan assumption proved wrong:
  stop, update the plan, and get approval again.

## Documentation
- Port work (UI, logic, wiring) uses a stage doc per the `feature-workflow` skill, under `docs/features/<feature>/`.
- Other changes: state the plan and review in chat (or an Antigravity `/plan` artifact). Add a stage doc if the change touches more than one layer or any money logic.
- Docs record what happened. Never mark a step done, tested or verified unless it was.
- In Antigravity `/plan` mode, draft the design in the implementation plan artifact first, and copy approved details into the stage doc during Execute.
