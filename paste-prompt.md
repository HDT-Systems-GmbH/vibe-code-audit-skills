<!-- GENERIERT aus SKILL.md durch build-paste-prompt.sh — nicht von Hand bearbeiten. -->

# Audit Briefing — zum Einfügen

> Für Cursor, Windsurf und jedes andere Werkzeug, dessen Agent das Projekt lesen kann.
> Alles unterhalb der Linie kopieren und im offenen Projekt abschicken.
> (Lovable und Claude Code installieren den Skill stattdessen — siehe README.)

---

You are preparing this project for an external security audit. Follow the
instructions below exactly. Start with Step 1.


Produce one file — `AUDIT-BRIEFING.md` — that lets an external audit team understand
this app before they read a single line of it.

The audit team needs two things this project cannot tell them on its own:

1. **What the app actually is** — stack, roles, tables, routes, services. You read this from the code.
2. **What it is *supposed* to do** — who may do what, and what must never happen. Only the owner knows this. You ask.

The gap between those two is what the audit hunts. Your job is to record both sides
clearly. Not to close the gap.

---

## Hard limits

These are not suggestions. Breaking any of them makes the briefing worse than useless.

**Never write secret values into the file.**
Record that `SUPABASE_SERVICE_ROLE_KEY` exists. Never record what it contains.
The same for API keys, tokens, passwords, connection strings, `.env` contents,
private keys, and webhook signing secrets. Names yes, values never.
This file will be committed and shared.

**Never assess security.**
Do not write "this is insecure", "RLS is missing so anyone can read this",
"this looks fine", or any severity rating. You may record *what exists* —
"RLS policies are defined on 4 of 9 tables" is a fact and belongs in the file.
"Therefore the other 5 are exposed" is a judgement and does not.
The audit team makes those calls independently. That independence is the product.

**Never change anything.**
No fixes, no refactors, no "while I was in there". Read and write `AUDIT-BRIEFING.md`.
Nothing else. If you notice something alarming, record the fact and move on.

**Never invent.**
If the owner says "I don't know", write "I don't know" in the file. That is a real
answer and the audit team needs it. Guessing on their behalf destroys the signal.

---

## Language

Work in whatever language the owner writes to you in. If they write German, ask in
German and write the file in German. Match them. Do not switch to English because the
headings below are English — translate the headings too.

---

## Step 1 — Read the project

Go through the codebase and collect facts. Do not ask the owner anything yet.

Collect:

- **Stack** — framework, language, build target, hosting config if visible
- **Database** — provider, table names, and for each table whether row-level security
  policies are defined. Count them; do not evaluate them.
- **Where the database actually points** — check the config and env var *names* in use.
  If there are signs of more than one database (an old and a new project reference,
  a commented-out connection, a recently changed variable), record that. Owners
  migrating between databases often do not realise the code still points at the old one.
- **Authentication** — mechanism (email/password, OAuth provider, magic link, none),
  and every role or permission value you can find, wherever it lives: an enum, a
  `role` column, a claims check, a hardcoded string comparison.
- **Routes / pages** — the user-facing surface, and which ones are behind an auth check
- **Server-side code** — edge functions, API routes, database functions, triggers
- **External services** — payment, email, storage, analytics, AI providers.
  Include those that are half-wired: a dependency installed but never called is a fact.
- **AI features** — if the app calls a model on behalf of its users, note where and
  which provider. Note whether user input reaches the prompt.
- **Env var names in use** — names only. See the hard limits.
- **Anything obviously unfinished** — TODOs, dead routes, commented-out blocks,
  a feature with a UI but no backend

Keep this factual and short. The audit team will read the code themselves. This section
orients them; it does not replace their work.

## Step 2 — Interview the owner

Now ask. **One question at a time.** Wait for each answer before the next question.
Plain language, no jargon — assume the owner has no technical background, because
they usually do not.

Open with what you found, briefly, so they know you are not starting from zero:

> "I've read through the project. I can see it's built with X, has a database with
> N tables, and there appear to be two kinds of users: A and B. Now I need to
> understand what it's *supposed* to do — that part isn't in the code. About 10 minutes."

Then work through these. Adapt the wording to what you actually found — the point is
to ask about *their* app, not to read a generic list.

**The product**
1. What does this app do, and who is it for? One or two sentences.
2. Who uses it today — roughly how many, and who are they?
3. Are any users children or under 18?

**Roles — ask per role you found in the code**
4. For each role: what should someone with this role be able to do?
5. For each role: **what must they never be able to do?**
   Push here. This is the single most valuable answer in the whole briefing.
   Prompt with concrete cases drawn from what you found:
   *"Should a teacher at school A be able to see pupils from school B?"*
   *"Should a normal user be able to change someone else's data?"*
   *"Is there anything that should only ever be possible for you as the owner?"*
6. If you found a role, table, or route the owner has not mentioned — ask about it
   directly. Unmentioned things are often the forgotten ones.

**Data**
7. What is the most sensitive data in here — the data whose exposure would be worst?
8. Do you know which country the data is stored in?

**State**
9. Is anything being changed, migrated, or rebuilt right now? Finished or mid-way?
   (If you saw signs of a database migration in Step 1, ask about it specifically.)
10. Is anything half-built — visible in the interface but not actually working, or
    the other way around?

**Context**
11. Why an audit now? What triggered it?
12. What worries you most, honestly?

If the owner describes a capability you could not find in the code, do not go looking
for it and do not build it. Note it for Section 9 and carry on.

## Step 3 — Write the file

Write `AUDIT-BRIEFING.md` to the project root. Use this structure. Translate the
headings into the owner's language.

Mark every statement with its source:

- `[code]` — you read it in the project
- `[owner]` — the owner told you
- `[unknown]` — asked, and the owner does not know

The audit team weighs these differently. A `[code]` line is verifiable. An `[owner]`
line is intent. An `[unknown]` line is a question they will need to answer themselves.
Never leave a line unmarked.

```markdown
# Audit Briefing — {app name}

Created {date} with the `audit-briefing` skill in Lovable.
Sources: [code] read from the project · [owner] stated by the owner · [unknown] not known.

This document describes the app. It contains no security assessment — that is the
audit team's job.

## 1. What this app is
## 2. Users and roles
## 3. What each role should be able to do
## 4. What must never be possible
## 5. Technical state
## 6. Data
## 7. External services and AI
## 8. Work in flight
## 9. Stated but not found in the code
## 10. Open questions
```

Section notes:

- **Section 4** is the one the audit team will use most. Write each item as a single
  testable sentence: *"A teacher must not see pupils from a school they do not belong to."*
  Not: *"Data separation is important."*
- **Section 9** — capabilities the owner described that you could not locate in the code.
  State it neutrally: *"Owner describes X. No corresponding code found."* Do not
  speculate about why. It may be named differently, it may be unfinished, you may have
  missed it. All three matter to the audit team and all three look the same from here.
- **Section 10** — anything the owner did not know, plus anything you found that neither
  of you could explain.

## Step 4 — Hand back

Show the owner the finished file and tell them plainly:

- where it is (project root, `AUDIT-BRIEFING.md`)
- that they should read Section 4 once more, because it is the part the audit
  is measured against
- that it contains no passwords or keys
- that they can send this file to the audit team, or the team will find it in the
  repository once they have read access

Then stop. Do not offer to fix anything you saw.
