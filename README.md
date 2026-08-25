# Audit Briefing Skill

A [Lovable skill](https://docs.lovable.dev/features/skills) that prepares a project for an
external security or code audit.

It reads the codebase, interviews the owner about what the app is *supposed* to do, and
writes a single `AUDIT-BRIEFING.md` into the project root.

Built by [HDT Systems](https://hdt-systems.com) for the Vibe-Code Audit service.

---

## Why

An audit team receiving a repository knows what the app **is**. It cannot know what the app
was **meant** to be — which role should see what, and what should never be possible. That
intent lives only in the owner's head, and vibe-coded projects rarely have it written down.

Without it, an auditor can find broken code but not broken *rules*. The most common failure
in an AI-built app is not a crash — it is a permission the interface hides and the database
still allows. Testing for that requires knowing the rule.

This skill writes the rule down.

## What it produces

`AUDIT-BRIEFING.md`, with every statement marked by source:

| Mark | Meaning |
|---|---|
| `[code]` | Read from the project — verifiable |
| `[owner]` | Stated by the owner — intent |
| `[unknown]` | Asked, not known — an open question |

Ten sections, of which two carry most of the value:

- **Section 4 — What must never be possible.** Each item a single testable sentence.
  This is what the audit is measured against.
- **Section 9 — Stated but not found in the code.** Capabilities the owner described
  that have no visible implementation. Recorded neutrally, not diagnosed.

## What it deliberately does not do

- **No security assessment.** It records that RLS policies exist on 4 of 9 tables.
  It does not conclude anything from that. The tool that built the app is the wrong
  tool to grade it — that independence is the whole point of an external audit.
- **No fixes.** It reads, it asks, it writes one file.
- **No secrets.** Variable names are recorded. Values never. The file gets committed.

## Install

The skill needs one thing to be worth running: **the agent must be able to read your
project.** Everything below is a way of arranging that.

### Lovable

**Settings → Skills → Add → Import from GitHub**, then paste:

```
https://github.com/HDT-Systems-GmbH/vibe-code-audit-skills/tree/main/audit-briefing
```

Adding from Settings is free. Running it costs one normal chat message.
Then open your project and type `/audit-briefing`.

### Claude Code

Clone the skill into your personal skills folder — available in every project:

```bash
git clone https://github.com/HDT-Systems-GmbH/vibe-code-audit-skills.git /tmp/vcas
mkdir -p ~/.claude/skills
cp -R /tmp/vcas/audit-briefing ~/.claude/skills/
```

No restart needed. Open your project and type `/audit-briefing`.

For a project-only install, use `.claude/skills/` in the repository instead.

### Cursor, Windsurf, and anything else that reads your code

No installation. Copy [`paste-prompt.md`](paste-prompt.md) and send it in the chat with
your project open. Same instructions, same result.

### Claude on the web

Custom skills on claude.ai require a **Pro, Max, Team, or Enterprise plan with code
execution enabled** — they cannot be uploaded on a free account. Upload the skill folder
as a ZIP under **Customize → Skills**.

Note that Claude on the web only sees your code if you connect the repository. Without
that, this skill has nothing to read and the interview-only version is the better tool —
ask HDT Systems for it.

## Run

Type `/audit-briefing`, or just ask in your own words: *"prepare this app for a security
audit"*. About 10 minutes of questions.

## Language

The skill mirrors whatever language you write in. Ask in German, get a German briefing.

## Paste-Version

`paste-prompt.md` is generated from `SKILL.md` — never edit it by hand. After changing
the skill, regenerate:

```bash
./build-paste-prompt.sh
```

## Licence

MIT. Use it, fork it, adapt it.
