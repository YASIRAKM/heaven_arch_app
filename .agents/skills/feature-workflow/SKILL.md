---
name: feature-workflow
description: >-
  Run the mandatory plan, review, execute process and write stage documentation for Heavens Architecture.
  Use whenever starting, resuming, or checking progress on any feature port, or when the user asks what is
  next, asks for status, or asks to plan or review work. port-react-ui, port-dotnet-logic, and wire-feature
  all run inside this process. Use even if the user only says "start clients" or "continue payroll".
---

# Feature workflow

This skill holds the mechanics of the policy in `.agents/rules/workflow.md`: where the documents go,
what each step produces, and how to record it.

## Stages
A WorkLedger module is delivered in three stages. Foundation work must land first (see
`docs/features/README.md`).

| Stage | Skill | Doc | Needs |
|---|---|---|---|
| UI | `port-react-ui` | `docs/features/<feature>/01-ui.md` | Theme and shared widgets |
| Logic | `port-dotnet-logic` | `docs/features/<feature>/02-logic.md` | API client foundation |
| Wiring | `wire-feature` | `docs/features/<feature>/03-wiring.md` | UI and Logic both Verified |

UI and Logic are independent, so either can go first.

## Starting or resuming
1. Read `docs/features/README.md` for the tracker and open foundation items.
2. If `docs/features/<feature>/` is missing, create `README.md` from
   [assets/feature-readme-template.md](./assets/feature-readme-template.md), then add a stage doc
   from [assets/stage-template.md](./assets/stage-template.md).
3. If a stage doc exists, read its Status and continue from there. Do not restart finished steps.
4. If a dependency is not Verified, tell the user what is blocking and stop.

## Step 1: Plan
- Status: `Draft`. Read the source files first and cite real paths and endpoints.
- Fill in the Plan section, including open questions. Do not guess a business rule: the UX spec says
  several policies are unspecified. List them as questions.
- Do not touch `lib/` or `test/`. (In Antigravity `/plan` mode, draft in the implementation plan
  artifact and copy approved details into the stage doc during Execute.)

## Step 2: Review
- Status: `In review`. Re-open the sources rather than trusting the plan, and look for what is wrong
  or missing.
- For a stage touching money, auth, or more than about ten files, get an independent read using
  `invoke_subagent` (`TypeName: "research"` or `"self"`): give the subagent only the plan and the
  source paths, without your conclusions.
- Work through the stage checklist in the template, and write each finding with what was done about it.
- Send the user a short summary: scope, risks, open questions, and the doc path. Then stop and wait.
- On approval, record who approved and the date. Status: `Approved`.

## Step 3: Execute
- Status: `In progress`. Follow the stage skill, and build only what the plan lists.
- Log deviations as you go, not from memory afterward. Scope changes go back to Plan (see `.agents/rules/workflow.md`).

## Step 4: Verify
- Run the `codegen` skill if generated code changed, then run the `verify` skill.
- Paste the actual result of each check into the doc. A failure stays recorded as a failure until it is
  fixed and re-run. iOS and macOS cannot be built on this Windows machine, so record them as not verified.

## Step 5: Document
- Fill in the Execution section: files changed, tests added, deviations, follow-ups.
- Status: `Verified`, or `Blocked` with the reason.
- Update `docs/features/<feature>/README.md` and the tracker in `docs/features/README.md`.
- Tell the user what was built, what was verified, and what is next.

## Status values
`Not started` → `Draft` → `In review` → `Approved` → `In progress` → `Verified`. Any step may become
`Blocked`. Only the `verify` skill passing can produce `Verified`.
