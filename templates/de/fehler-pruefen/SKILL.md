---
name: fehler-pruefen
description: Prüft das Projekt gegen eine Liste von häufigen Fehlern in Apps, Servern, Bots und Spielen, und behebt, was sich belegen lässt. Verwenden, wenn der Nutzer nach Fehlern oder Sicherheitslücken suchen lassen will, vor einer Veröffentlichung und wenn die Liste neue Einträge hat.
---
# Auf bekannte Fehler prüfen

Die Liste steht in `FEHLERLISTE.md` neben dieser Datei. Jeder Eintrag hat eine Kennung und sagt, was schiefgeht, wie man es prüft und
wie man es behebt. Sie ist ein Anfang und kein Beweis, dass ein Projekt fehlerfrei oder sicher ist. Sag das auch im Ergebnis.

## Ablauf

1. Neuesten Stand aus Git holen. Ohne Remote überspringen. Klappt es wegen lokaler Änderungen nicht, anhalten und melden; Änderungen aus der eben gemachten Einrichtung zählen nicht. Regeln und Notizen des Projekts
   lesen, vor allem `Entscheidungen.md`: Was wie ein Fehler aussieht, kann so entschieden sein.
2. Die Abschnitte und Einträge wählen, die zum Projekt passen (siehe `Wann` in der Liste), und nennen, welche du auslässt. In `Wissen.md` nach der Zeile
   `Fehlerliste geprüft bis <Version>` suchen: Gibt es sie und will der Nutzer keine volle Prüfung, dann Einträge mit höherer Version
   bei `seit` ansehen, dazu den Code, der sich seit diesem Datum geändert hat, und damals Ausgelassenes, das jetzt passt.
3. Jeden Eintrag **im Code** prüfen und ausprobieren, wo das gefahrlos geht (am eigenen Rechner, mit Testdaten, nie gegen laufende
   Systeme oder fremde Server). Zu jedem Fund Datei und Zeile, den Ablauf und die Sicherheit nennen: *ausprobiert*, *im Code gelesen*
   oder *Verdacht*. Was sich nicht ausprobieren lässt, etwa am echten Handy oder mit Bildschirmvorleser, im Code prüfen und als Ausnahme nennen. Kein Fund ohne Stelle im Code.
4. **Direkt beheben**, wenn der Nutzer Korrekturen zugestimmt hat: alles, was belegt, klein und leicht rückgängig zu machen ist. Erst
   einen Test schreiben, der genau wegen dieses Fehlers scheitert, dann beheben, dann die Tests des Projekts laufen lassen. Zuerst die fünf
   schwersten, dann das Ergebnis zeigen und fragen, ob es weitergehen soll. Musstest du einen Wert wählen, etwa eine Grenze, nenne ihn. Ein Thema je Commit,
   falls du committen darfst.
5. **Vorher fragen**, wenn die Korrektur die normale Nutzung oder das Format vorhandener Daten ändert, Anmeldung, Preise oder Rechtstexte berührt, ein
   neues Paket oder einen neuen Dienst braucht oder ein laufendes System betrifft. Ehrliche Fehlermeldungen und Schutz
   vor dem Überschreiben von Daten zählen nicht als geänderte Nutzung. Nie von dir aus löschen, veröffentlichen, ausrollen
   oder einen Schlüssel sperren.
6. Dasselbe Muster im Rest des Projekts suchen, bevor du einen Eintrag abschließt.
7. Berichten: was behoben ist, was eine Entscheidung braucht, was nur Verdacht ist, was nicht geprüft wurde. Das Schwerste zuerst.

## Wohin mit den Funden

- **Offene Sicherheitslücken:** nur dem Nutzer im Chat sagen. Nie in Notizen, Commit-Texte, Issues oder öffentliche Pull Requests.
  Commit-Texte und Testnamen neutral halten. In einem öffentlichen Repo vor dem Pushen von Korrektur und Test einer Lücke fragen.
  Bleiben Lücken offen, dem Nutzer vorschlagen, sie an einem privaten Ort festzuhalten.
- **Echter Schlüssel oder echtes Passwort im Repo:** sofort dem Nutzer melden. Es muss beim Anbieter gesperrt und erneuert werden. Die Datei zu
  löschen reicht nicht, weil es in der Historie bleibt. Den Wert nie ausgeben.
- Fragen und Fehler ohne Sicherheitsrisiko kommen nach `Offen.md`, Erkenntnisse nach `Wissen.md`.
- Am Ende in `Wissen.md` die Zeile `Fehlerliste geprüft bis <Version> am <JJJJ-MM-TT>, ausgelassen: <Abschnitte oder Einträge>` setzen. Die Version steht oben in `FEHLERLISTE.md`.
  Nur, wenn alle übrigen Einträge geprüft sind. Nie eine offene Lücke darin nennen.
