# Prompt a Day · 2026-12-13 · Permissions and hooks

**Why:** every "always allow" you click adds a rule, and nobody reviews them. Over a few months you end up with wildcards that let the agent run almost anything, one-off commands with tokens pasted into them, and rules in CLAUDE.md that a hook could enforce for real.

When we ran this on our own repo it found three API tokens sitting in plain text in our permission rules. Ask your agent this, then come back and tell us the most useful thing it found.

## Prompt

```text
Audit how this repo configures its coding agent. Read every layer that applies: project .claude/settings.json and settings.local.json, user ~/.claude/settings.json, any managed settings, hook scripts, and the rules in CLAUDE.md/AGENTS.md (or your agent's equivalents). Read only; change nothing, and never print secret values (give file:line).

Report, ranked by severity, with file:line for each:
1. Secrets or tokens pasted into allow rules or hooks.
2. Permissions broader than needed: wildcard interpreters (bash, python, node), git push/force, deploys, cloud writes, rm -rf, curl, unscoped Write/Edit, empty deny list. Say what to narrow them to.
3. Stale one-off rules to delete.
4. Read-only commands that are safe to allow, only if not already covered.
5. Mechanically checkable rules in the docs (protected files, forbidden commands, required checks) that should be a PreToolUse/PostToolUse hook. Skip rules that need judgment, and skip formatting hooks if the repo says formatting is not enforced. Check the repo's lint config and git history for evidence a rule is broken.

End with the exact JSON edits for each file, as a diff. Keep it under one page.

Finish with one line I can share: the most useful thing you found.
```

## Reply

What was the most useful thing it found? (Bonus: how many rules did you delete?)

Reply in today's discussion: https://github.com/georgemayer/prompt-a-day/discussions/2
