# Projekt-Karte

Dieses Projekt läuft über die **Software Factory**: Specs entstehen lokal, die Factory baut, testet und öffnet Pull Requests. Gemergt wird nur vom Menschen.

## Welcher Workflow gilt
- `docs/agents/` existiert → **pocock**
- sonst → **starter-kit**

Nur die Angaben zum geltenden Workflow beachten.

## Ablauf
Einmal zu Beginn: `/init`. Liest `docs/briefing.md`, legt Vision (`docs/PRD.md`), Stack (`docs/stack.md`), Design (`docs/design-system.md`) und Feature-Karte (`features/INDEX.md`) fest und richtet das Projekt-Grundgerüst ein.

**pocock**
1. Einmalig `/setup-matt-pocock-skills`: Issue-Tracker GitHub, das Label für `ready-for-agent` heißt `factory`.
2. Pro Feature `/grill-with-docs`, danach in derselben Sitzung `/to-spec`. Die Spec ist das GitHub Issue mit dem Label `factory`. Sie ist der Vertrag, die Factory übernimmt sie automatisch.
3. Pull Request prüfen (inkl. Vorschau-Link) und mergen, danach `/retro`.

**starter-kit**
1. `/write-spec PROJ-X`: Spec im Interview erarbeiten → `features/PROJ-X-name/spec.md`. Sie ist der Vertrag.
2. `/to-factory PROJ-X`: an die Factory übergeben.
3. Pull Request prüfen (inkl. Vorschau-Link) und mergen.

Bugs brauchen keine Spec: Issue mit Label `factory`, das beschreibt, was falsch ist und was stattdessen passieren soll.

## Wo was liegt
- `docs/briefing.md`: Ausgangslage
- `docs/PRD.md`: Vision und Ziele
- `docs/stack.md`: Technik-Entscheidungen und Konventionen (verbindlich für die Factory)
- `docs/design-system.md`: Gestaltung
- `.factory/setup.json`: wie installiert, gestartet und geprüft wird
- `.factory/Dockerfile` (optional): zusätzliche Werkzeuge für die Factory, falls der Stack nicht auf Node läuft
- `features/INDEX.md`: geplante Features und Bau-Reihenfolge
- nur pocock: Specs und Tickets als GitHub Issues, `GLOSSARY.md` (Begriffe), `docs/adr/` (Entscheidungen), `docs/agents/` (Einstellungen der Skills)
- nur starter-kit: `features/PROJ-X-name/` mit `spec.md` (Mensch), `design.md` und `qa-report.md` (Factory)

## Regeln
- Erst die Spec, dann die Umsetzung. Kein Feature ohne Spec (pocock: GitHub Issue, starter-kit: `spec.md`).
- Commits: pocock `typ: Beschreibung (#Issue)`, starter-kit `typ(PROJ-X): Beschreibung`
