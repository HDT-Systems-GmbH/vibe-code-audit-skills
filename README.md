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

In Lovable: **Settings → Skills → Add → Import from GitHub**, then paste the URL of the
`audit-briefing` directory in this repository.

Adding a skill from Settings is free. Running it costs one normal chat message.

## Run

Open the project and type:

```
/audit-briefing
```

Or just ask for it in your own words — "prepare this app for a security audit", or the
same in German. Takes about 10 minutes of questions.

## Language

The skill mirrors whatever language you write in. Ask in German, get a German briefing.

## Licence

MIT. Use it, fork it, adapt it.
