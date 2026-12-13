# Prompt a Day · 2026-12-12 · Review your CLAUDE.md

**Why:** your CLAUDE.md is loaded into every session. Every stale command, shouted rule and one-off note costs context and steers the agent wrong, and nobody re-reads the file once it's written.

Ask your agent this right now, then come back and tell us how far off your CLAUDE.md was. (Mine was terrible lol)

## Prompt

```text
Review this repo's agent instruction files (CLAUDE.md at the root and in subdirectories, .claude/CLAUDE.md, AGENTS.md, and any files they import) against Anthropic's latest guidance on prompting and on writing CLAUDE.md. Use web search to find the current versions, starting with code.claude.com/docs/en/memory and Anthropic's Claude prompting best-practices page. Don't rely on what you remember: the guidance changes.

Tell me what is superfluous, counterproductive or inaccurate, quoting the lines where it matters:

1. Inaccurate: commands, paths, scripts or rules that no longer match the repo. Check them against the code.
2. Superfluous: what you would do anyway by default, what duplicates other docs, and what only matters to one area (that belongs in a nested CLAUDE.md, a doc or a skill).
3. Counterproductive: shouting (ALL CAPS, NEVER, CRITICAL) where plain wording would do, vague rules, contradictions, rules with no reason given, and anything that costs context in every session for little gain.

Score it: what % of the file would you keep as is?

Then offer to write a shorter version (only write it if I say yes), and suggest one line to add at the top: "Last reviewed: <today's date>. If this is four or more weeks old, rerun this review after your current task."

Don't commit anything.
```

## Reply

What % did you keep? Reply in today's discussion: https://github.com/georgemayer/prompt-a-day/discussions/1

(Bonus: paste the worst line.)
