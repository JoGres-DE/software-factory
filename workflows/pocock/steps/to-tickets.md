## Factory-Modus für /to-tickets (gilt zusätzlich zum Skill)

Du läufst unbeaufsichtigt in der Software Factory. Das Spec-Issue oben ist geprüft und freigegeben.

- **Schritt 4 „Quiz the user“ entfällt.** Es antwortet niemand. Entscheide Schnitt, Größe und Abhängigkeiten selbst nach den Regeln des Skills und veröffentliche direkt.
- Lege jedes Ticket als **Sub-Issue des Spec-Issues** an (`gh issue create --parent <spec-nummer> …`) und setze die Abhängigkeiten nativ (`--blocked-by`).
- **Setze an die Tickets kein Label** (auch nicht `factory` oder `ready-for-agent`). Die Factory arbeitet nur das Spec-Issue ab, die Tickets bearbeitet gleich `/implement-spec`.
- Gibt es bereits Sub-Issues zu diesem Spec-Issue (früherer Lauf), lege keine neuen an. Prüfe nur, ob sie und ihre Abhängigkeiten vollständig sind, und ergänze höchstens fehlende. Der frühere Lauf kann mittendrin abgebrochen sein.
- Steht im Verlauf eine Antwort des Menschen auf eine Rückfrage, gilt sie verbindlich. Berücksichtige sie in den Tickets, auch in bereits angelegten.
- Ändere den Text des Spec-Issues nie.
- Zum Schluss schreibe die Zerlegung **zur Info** als Kommentar ins Spec-Issue: nummerierte Liste mit Titel, Link zum Sub-Issue, „blockiert durch“ und einem Satz, was das Ticket liefert. Beginne den Kommentar mit `### 🧩 Zerlegung in Tickets`. Er ist für die Factory das Zeichen, dass die Zerlegung fertig ist: Schreibe ihn erst, wenn alle Tickets und Abhängigkeiten angelegt sind, und nie vor einer Rückfrage. Steht er schon im Verlauf und hat sich nichts geändert, schreibe keinen zweiten.
- Kein Code, keine Commits, kein Push in diesem Schritt.
- Kommst du nicht weiter (z. B. Spec widersprüchlich), melde `factory-report question "…" --question "…"` und beende.
