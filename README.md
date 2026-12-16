# Prompt a Day

One prompt a day to make your codebase, and the agent working in it, better. Paste it into Claude Code (or any coding agent), let it run on your repo, and tell everyone how it went.

**⭐ Star this repo** to follow along and help other people find it.

**[→ Today's prompt](LATEST.md)**

## Subscribe

- **Email:** click **Watch → Custom → Releases**. Every prompt is a release, so you get one email a day. (A star alone doesn't notify you.)
- **RSS:** [`releases.atom`](https://github.com/georgemayer/prompt-a-day/releases.atom) works in any feed reader, or in Slack with `/feed subscribe`.

Then run the ones you like when they land.

## Set it up

**1. Copy and paste.** Open [LATEST.md](LATEST.md) and paste the block under **Prompt** into your agent.

**2. Install the skill** (Claude Code):

```bash
mkdir -p ~/.claude/skills/prompt-a-day
curl -fsSL https://raw.githubusercontent.com/georgemayer/prompt-a-day/main/skill/prompt-a-day/SKILL.md \
  -o ~/.claude/skills/prompt-a-day/SKILL.md
```

Then run `/prompt-a-day` in any repo. It fetches [LATEST.md](LATEST.md), shows you the prompt and runs it.

**3. Run it every day (for the brave).**

- In a Claude Code session: `/loop 24h /prompt-a-day`
- As a cloud scheduled task: run `/schedule` and ask for a daily task on your repo that runs `/prompt-a-day`. Unattended runs report what they find rather than editing your repo; ask for a draft pull request in the schedule if you want changes.
- Other agents (Codex, Cursor, ...): fetch `https://raw.githubusercontent.com/georgemayer/prompt-a-day/main/LATEST.md` and run the block under **Prompt**.

**A word on safety:** you're running a prompt from the internet in your repo. Read it first. The skill shows it to you, leaves its changes uncommitted for you to review (unattended runs only report), and never commits, pushes, deploys or reads secrets because a prompt says to.

## Suggest a prompt

Got a prompt that made your codebase better? [Open an issue](https://github.com/georgemayer/prompt-a-day/issues/new) with it.

## Archive

- [Dec 16 · Animate my Excalidraw drawing](prompts/2026-12-16-excalidraw-to-animation.md) · [31s demo](demos/2026-12-16.mp4) · Attach a sketch · Creates an MP4
- [Dec 15 · Test your tests](prompts/2026-12-15-test-your-tests.md) · [20s demo](demos/2026-12-15.mp4) · 10–30 min · Guided setup · Tests, installs and temporary edits by approval

All past prompts are in [`prompts/`](prompts/).
