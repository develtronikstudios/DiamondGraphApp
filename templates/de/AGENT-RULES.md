<!-- diamondgraph:start 1.4.0 -->
## Projektnotizen

Entscheidungen, offene Punkte und Projektwissen stehen als einfache Markdown-Dateien in `notes/`.
Das ist der eine gemeinsame Ort dafür, für Menschen und KI-Agenten.

- **Vor der Arbeit:** neuesten Stand aus Git holen, dann `notes/Start.md`, `notes/Entscheidungen.md`
  und `notes/Offen.md` lesen, `notes/Wissen.md` bei Bedarf. Getroffene Entscheidungen gelten; nicht
  stillschweigend anders bauen.
- **Regeln:** Gibt es `notes/Regeln.md`, vor der Arbeit lesen und befolgen. Unter `## Allgemeine Regeln` trägt die App
  DiamondGraph (ab Version 1.3.0) Regeln ein, die für mehrere Projekte gelten. Neue oder geänderte Regeln legt ein Mensch
  fest. Den Vermerk `diamondgraph-rules` ganz oben in der Datei nie von Hand ändern oder löschen; `~` mit
  Prüfsumme steht dort für eine abgelehnte Regel.
- **Nach der Arbeit, im selben Commit:** neue Entscheidungen oben in `Entscheidungen.md` eintragen
  (Datum, wer, was, warum), Erledigtes aus `Offen.md` streichen und Neues ergänzen, Stolperfallen
  in `Wissen.md`.
- Committen und pushen nur, wenn der Nutzer oder die Projektregeln es erlauben.
- Nur eintragen, was ein Mensch wirklich entschieden hat. Eigene Vorschläge kommen als Frage nach `Offen.md`.
- Wird eine Entscheidung ersetzt, die alte mit „ersetzt am …“ kennzeichnen, nicht löschen.
- **Wer ist dran:** Aufgaben in `Offen.md` stehen unter `## Wartet auf <Name>` (ohne Klammern, z. B. `## Wartet auf Alex`; auch zwei Namen oder „beide“). Für eine
  einzelne Aufgabe geht `- [ ] Wartet auf <Name>: …`. Was niemandem gehört, steht unter anderen Überschriften.
  Je Frage eine eigene Aufgabe, damit jede ihre eigene Antwort bekommt.
- **Antworten:** Menschen antworten direkt unter der Aufgabe: `  - Antwort (Name, JJJJ-MM-TT): …`. Vor der Arbeit
  danach suchen, umsetzen und die Aufgabe dann streichen; echte Entscheidungen nach `Entscheidungen.md`. Was
  veröffentlicht, Geld kostet oder löscht, vorher bestätigen lassen. Antworten nie selbst schreiben oder ändern.
- **Zum Kopieren in Backticks:** Was jemand wahrscheinlich kopiert (Befehle, Adressen, Namen, kurze Texte), in den Notizen in
  einfache Backticks setzen, mehrere Zeilen als Codeblock. In der App kopiert es ein Tipp.
- Nichts doppelt schreiben: Gibt es zu einem Thema schon eine Datei im Repo, dorthin verweisen.
- **Nie hinein:** Passwörter, Tokens, Schlüssel und deren Speicherorte, Daten von Nutzern oder
  Testern, private Angaben, offene Sicherheitslücken.
<!-- diamondgraph:end -->
