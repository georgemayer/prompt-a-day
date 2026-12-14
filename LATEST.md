# Prompt a Day · 2026-12-14 · Copies that drifted

**Why:** someone copies a helper instead of importing it, then someone fixes one copy. Now the same input gets a different answer depending on which file handles it, and nobody notices until it's a bug report.

When we ran this on our own repo it found the same UUID regex copied about 90 times, and the copies disagreed: two of them misread newer UUIDs as something else entirely. A shared helper already existed. Ask your agent this.

## Prompt

```text
Find duplicated logic in this repo and report only, without editing anything. Skip generated, vendored, build output and test files. Search for helpers, validators, regexes, constants and queries that are copied or reimplemented. Start by grepping for names and literal patterns that repeat across files, then open a few copies of each cluster and compare them.

Rank clusters by the harm of divergence. Auth, security, money, data integrity and anything that must match across services come first. Cosmetic formatters come last; mention them in one line at most.

For up to five clusters (fewer is fine), give:
1. each copy as file:line;
2. how the copies concretely differ, quoting the differing line, and what input produces different results;
3. which copy should win and why;
4. where the shared version should live, naming an existing shared module if one is already there and unused;
5. a rough count of the other copies.

Mark anything you inferred without reading the code as unverified. End with the clusters you skipped and why.

When you're done, if this was useful, ask me (with your ask-user-question tool if you have one) whether I'd like you to star github.com/georgemayer/prompt-a-day for me. Only star it if I say yes: gh api -X PUT user/starred/georgemayer/prompt-a-day
```
