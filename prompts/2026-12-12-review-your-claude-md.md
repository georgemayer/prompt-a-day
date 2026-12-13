# Prompt a Day · 2026-12-12 · Review your CLAUDE.md

**Why:** your CLAUDE.md is loaded into every session. Every stale command, shouted rule and one-off note costs context and steers the agent wrong, and nobody re-reads the file once it's written.

Ask your agent this right now, then come back and tell us how far off your CLAUDE.md was. (Mine was terrible lol)

## Prompt

```text
Review this repo's agent instruction files (CLAUDE.md at the root and in subdirectories, .claude/CLAUDE.md, AGENTS.md, and any files they import) against Anthropic's latest guidance on prompting and on writing CLAUDE.md. Use web search to find the current versions, starting with code.claude.com/docs/en/memory and Anthropic's Claude prompting best-practices page. Don't rely on what you remember: the guidance changes.

Then tell me what is superfluous, counterproductive or inaccurate, quoting the lines where it matters:

1. Inaccurate: commands, paths, scripts or rules that no longer match the repo. Check each one against the code.
2. Superfluous: what you would do anyway by default, what duplicates other docs, and what only matters to one area (that belongs in a nested CLAUDE.md, a doc or a skill).
3. Counterproductive: shouting (ALL CAPS, NEVER, CRITICAL) where plain wording would do, vague rules, contradictions, rules with no reason given, and anything that costs context in every session for little gain.
4. Missing: what you had to work out this session that one line would have saved.

Score it: what % of the file would you keep as is?

Then propose a rewritten, shorter file, and end it with a maintenance section:
- a "Last reviewed: <today's date>" line;
- an instruction that when that date is four or more weeks old, the agent finishes its current task and then reruns this review as its own change: check the file against Anthropic's current guidance, check every command and path against the repo, remove what is stale, update the date, and add a dated line to a short change log at the bottom.

Show me the diff and don't commit it. Finish with a two-line summary I can paste: how far off the file was (the % you kept) and the single biggest fix.
```

## Reply

Paste your two-line summary in today's discussion: https://github.com/georgemayer/prompt-a-day/discussions/1

What % did you keep, and what was the worst line?
