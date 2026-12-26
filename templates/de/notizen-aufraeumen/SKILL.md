---
name: notizen-aufraeumen
description: Gleicht die Projektnotizen in notes/ und die README mit dem echten Stand ab und berichtigt Veraltetes. Verwenden, wenn der Nutzer die Notizen aufräumen, prüfen oder aktualisieren lassen will, etwa einmal im Monat oder vor einer Veröffentlichung.
---
# Notizen aufräumen

Ziel: Wer die Notizen liest, bekommt keinen falschen Stand. Es geht ums Berichtigen, nicht ums Umschreiben.

## Ablauf

1. Neuesten Stand aus Git holen. Klappt das wegen lokaler Änderungen nicht, anhalten und melden. Dann `Start.md`,
   `Entscheidungen.md`, `Offen.md`, `Wissen.md` und, falls vorhanden, `Regeln.md` in `notes/` ganz lesen.
2. Jede prüfbare Aussage gegen die Quelle halten:
   - Versionen gegen die Projektdateien
   - genannte Dateien, Ordner, Befehle und Links: gibt es sie noch?
   - Aussagen über Verhalten: gegen den Code
   - „fertig“, „offen“, „noch nicht“: gegen die Git-Historie
   - Notizen untereinander: Widerspricht `Wissen.md` einer neueren Entscheidung?
3. In Dateien, auf die `Start.md` verweist, nur Versionen, Pfade, Befehle, Widersprüche zu Entscheidungen und Stellen
   mit „noch nicht“, „fehlt“, „offen“ oder „Stand“ prüfen.
4. In `Offen.md` nach Antworten suchen und sie nach den Projektregeln umsetzen. Was veröffentlicht, Geld kostet
   oder löscht, vorher bestätigen lassen.

## Was geändert werden darf

- **Direkt berichtigen:** was sich eindeutig belegen lässt.
- **`Offen.md`:** Erledigtes nur streichen, wenn es belegt ist. Ein Test durch Menschen gilt erst als erledigt, wenn sie es sagen.
- **`Entscheidungen.md`:** nie löschen oder umdeuten. Überholtes mit „ersetzt am …“ kennzeichnen.
- **Antworten** von Menschen und **`Regeln.md`** nie ändern. Veraltete Regeln als Frage nach `Offen.md`.
- **Unklare Widersprüche:** nicht raten, als Frage nach `Offen.md`. Was sich nur nicht prüfen lässt, bloß im Ergebnis nennen.
- Doppeltes auf eine Stelle kürzen und dorthin verweisen.
- Das Datum bei „Stand“ in `Start.md` nur ändern, wenn der ganze Absatz geprüft ist.
- Änderungslisten und alte Prüfberichte sind Geschichte und bleiben, wie sie sind.
- Passwörter, Tokens, private Angaben oder offene Sicherheitslücken in den Notizen: entfernen und melden, ohne den Inhalt zu
  wiederholen. Dazusagen, dass sie in der Git-Historie sichtbar bleiben und Zugangsdaten deshalb erneuert werden müssen.

## Ergebnis

Committen und pushen nur, wenn der Nutzer oder die Projektregeln es erlauben. Danach kurz: was falsch war und berichtigt ist,
welche Fragen neu sind, was sich nicht prüfen ließ. War alles richtig, reicht ein Satz.
