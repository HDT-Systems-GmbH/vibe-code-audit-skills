#!/usr/bin/env bash
# Erzeugt paste-prompt.md aus SKILL.md.
# SKILL.md ist die einzige Quelle — paste-prompt.md nie von Hand bearbeiten.
#
# Findet SKILL.md entweder neben dem Skript oder in audit-briefing/,
# damit derselbe Aufruf im hdt-ops-Repo und im oeffentlichen Repo funktioniert.
set -euo pipefail
cd "$(dirname "$0")"

if   [ -f SKILL.md ];                then SRC="SKILL.md"
elif [ -f audit-briefing/SKILL.md ]; then SRC="audit-briefing/SKILL.md"
else echo "SKILL.md nicht gefunden" >&2; exit 1
fi

{
  cat <<'HEADER'
<!-- GENERIERT aus SKILL.md durch build-paste-prompt.sh — nicht von Hand bearbeiten. -->

# Audit Briefing — zum Einfügen

> Für Cursor, Windsurf und jedes andere Werkzeug, dessen Agent das Projekt lesen kann.
> Alles unterhalb der Linie kopieren und im offenen Projekt abschicken.
> (Lovable und Claude Code installieren den Skill stattdessen — siehe README.)

---

You are preparing this project for an external security audit. Follow the
instructions below exactly. Start with Step 1.
HEADER

  # Frontmatter (erster ---/--- Block) und die H1 entfernen, Rest uebernehmen
  awk '
    NR==1 && /^---$/ { infm=1; next }
    infm && /^---$/  { infm=0; next }
    infm             { next }
    /^# Audit Briefing$/ && !seen { seen=1; next }
    { print }
  ' "$SRC"
} > paste-prompt.md

echo "paste-prompt.md neu erzeugt aus $SRC ($(wc -l < paste-prompt.md | tr -d ' ') Zeilen)"
