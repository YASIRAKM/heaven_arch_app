---
name: rules
description: List the Heavens Architecture project rules, or show and apply one by name.
argument-hint: [rule-name]
disable-model-invocation: true
---

# Project rules

The rule files in `.claude/rules/` are the single source. Read them at run time. Never copy their
content into this skill.

Requested rule: `$ARGUMENTS`

## No rule requested

List every `.md` file in `.claude/rules/`. For each one, show:

- the file name without `.md`, which is the name to pass to `/rules`
- a one-line summary taken from its heading and opening lines
- `always loaded` if it has no `paths:` frontmatter, or the `paths:` patterns if it has them

End with: `Use /rules <name> to show and apply one.`

## Rule requested

1. Read `.claude/rules/<name>.md`, ignoring case and any trailing `.md` in the name.
2. Show its key points, keeping any hard requirements exact.
3. Follow that rule for the rest of the session, including outside its `paths:` scope.

If no file matches, say so and list the valid names. Do not guess a close match.
