---
name: rules
description: >-
  List all Heavens Architecture project rules in .agents/rules/, or inspect and enforce a specific
  rule by name outside its normal glob scope. Use when the user asks to view, list, or apply project rules.
---

# Project rules

The rule files in `.agents/rules/` are the single source. Read them at run time; never copy their
content into this skill.

## If no specific rule is requested

1. List every `.md` file in `.agents/rules/`. For each one, read its frontmatter and opening lines and show:
   - The file name without `.md` (the rule name)
   - A one-line summary taken from its heading/description
   - `always_on` or its `globs` pattern
2. End by telling the user they can ask to load and apply any rule by name (for example: `"apply rule react-to-flutter"`).

## If a specific rule is requested

1. Read `.agents/rules/<name>.md` (case-insensitive, ignoring any trailing `.md`).
2. Show its key points, keeping any hard requirements exact.
3. Follow that rule for the rest of the session, including outside its `globs:` scope.

If no file matches, say so and list the valid rule names. Do not guess a close match.
