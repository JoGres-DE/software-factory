#!/usr/bin/env bash
# Legt ein neues Projekt aus dem Factory-Template an und hängt es an deine Factory.
# Läuft auf deinem Rechner (nicht auf dem Server).
#
#   ./scripts/new-project.sh <projektname> [--public]
#
# Einstellungen (Umgebungsvariablen oder ~/.config/software-factory/env):
#   FACTORY_SERVER    SSH-Ziel deines Servers, z. B. root@203.0.113.10, oder ein Benutzer mit sudo-Rechten
#                     (name@203.0.113.10 oder ein Alias aus ~/.ssh/config). OTP und sudo-Passwort werden abgefragt.
#   FACTORY_TEMPLATE  Template-Repo (Standard: AlexPEClub/factory-template)
#   FACTORY_DIR       Pfad der Factory auf dem Server (Standard: /opt/software-factory)
set -euo pipefail
[ -f "$HOME/.config/software-factory/env" ] && . "$HOME/.config/software-factory/env"

NAME="${1:?Aufruf: ./scripts/new-project.sh <projektname> [--public]}"
VISIBILITY="--private"; [ "${2:-}" = "--public" ] && VISIBILITY="--public"
DEFAULT_TEMPLATE=AlexPEClub/factory-template
TEMPLATE="${FACTORY_TEMPLATE:-$DEFAULT_TEMPLATE}"
PROJECT_CLAUDE_MD="$(cd "$(dirname "$0")/.." && pwd)/templates/project-CLAUDE.md"
SERVER="${FACTORY_SERVER:?FACTORY_SERVER fehlt, z. B. export FACTORY_SERVER=root@1.2.3.4 (oder ein Benutzer mit sudo)}"
FDIR="${FACTORY_DIR:-/opt/software-factory}"
OWNER=$(gh api user --jq .login)
REPO="$OWNER/$NAME"
# add-repo.sh braucht root (Konfiguration unter /etc, gh-Anmeldung von root). Andere Benutzer nehmen sudo.
SSH_USER=$(ssh -G "$SERVER" | awk '$1 == "user" { print $2 }')
REMOTE="$FDIR/scripts/add-repo.sh $REPO"
[ "$SSH_USER" = "root" ] || REMOTE="sudo -H $REMOTE"

echo "▶ Repo $REPO aus $TEMPLATE anlegen"
gh repo create "$REPO" $VISIBILITY --template "$TEMPLATE" >/dev/null
# GitHub erzeugt das Repo aus dem Template asynchron: kurz warten, bis der erste Commit da ist
for i in $(seq 1 30); do gh api "repos/$REPO/commits?per_page=1" >/dev/null 2>&1 && break; sleep 2; done
gh repo clone "$REPO" "$NAME" -- --quiet
cd "$NAME"

# Die Standard-Vorlage beschreibt nur den Workflow starter-kit. Eigene Vorlagen bleiben, wie sie sind.
if [ "$TEMPLATE" = "$DEFAULT_TEMPLATE" ] && ! cmp -s "$PROJECT_CLAUDE_MD" CLAUDE.md; then
  echo "▶ CLAUDE.md für beide Workflows einsetzen"
  cp "$PROJECT_CLAUDE_MD" CLAUDE.md
  { git add CLAUDE.md && git commit -q -m "docs: CLAUDE.md für beide Factory-Workflows" && git push -q; } \
    || echo "  Hinweis: CLAUDE.md ist angepasst, aber noch nicht gepusht. Bitte später selbst committen und pushen." >&2
fi

echo "▶ An die Factory auf $SERVER hängen"
# -t: Terminal für die Passwort- bzw. OTP-Abfrage von sudo
if ! ssh -t "$SERVER" "$REMOTE"; then
  echo >&2
  echo "✗ Das Projekt liegt in $(pwd), ist aber noch nicht an die Factory angebunden." >&2
  echo "  Nicht das ganze Skript wiederholen (das Repo gibt es schon), sondern nur:" >&2
  echo "    ssh -t $SERVER '$REMOTE'" >&2
  exit 1
fi

echo
echo "Fertig: $(pwd)"
cat <<'EOT'
Nächste Schritte:
  1. Briefing in docs/briefing.md legen
  2. Claude Code hier starten und /init ausführen, Ergebnis committen und pushen

Weiter je nach Workflow der Factory (auf dem Server: factory-workflow):

  pocock
  3. Einmalig /setup-matt-pocock-skills: Issue-Tracker GitHub, Standard-Labels NICHT behalten,
     sondern für ready-for-agent den Namen "factory" eintragen. Committen und pushen.
  4. Pro Feature in derselben Sitzung: /grill-with-docs, dann /to-spec

  starter-kit
  3. Pro Feature: /write-spec PROJ-X, dann /to-factory PROJ-X
EOT
