## Factory-Modus für /implement (gilt zusätzlich zum Skill)

Du läufst unbeaufsichtigt in der Software Factory, auf dem Branch `factory/$ISSUE` mit offenem PR. Was zu tun ist, steht oben im Auftrag (Modus) und in den letzten Kommentaren: Befunde aus der Abnahme, ein Änderungswunsch des Menschen, seine Antwort auf eine Rückfrage oder ein Hinweis nach einem Fehler.

**Bei einer Antwort oder einem erneuten Versuch** stehen die eigentlichen Befunde bzw. der Änderungswunsch weiter oben im Verlauf, vor der Rückfrage oder dem Fehlerkommentar. Such den letzten davon heraus und prüfe mit `git log` und im Code, was schon umgesetzt ist. Arbeite den Rest vollständig ab und beachte dabei die Antwort bzw. den Hinweis des Menschen. Ist alles schon umgesetzt, ändere nichts, der Abschluss läuft danach.

- Setze genau das um, auf demselben Branch, mit `/tdd` wo sinnvoll und `/code-review` zum Schluss.
- Commit und `git push`. Keinen neuen PR öffnen, nie in den Standard-Branch mergen.
- Den Text des Spec-Issues nie ändern.
- Nie im Chat fragen. Bei echter Unklarheit `factory-report question "…" --question "…"` und beenden.
