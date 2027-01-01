# DiamondGraph-Anleitung

*[English version](README.md)*

Notizen, die du **und** deine KI-Agenten gemeinsam pflegen, direkt in deinem Git-Repo.

KI-Agenten vergessen zwischen zwei Sitzungen alles. Du erklärst dieselbe Entscheidung noch einmal,
oder die KI baut still etwas, das du längst ausgeschlossen hattest. Dagegen helfen fünf kleine
Markdown-Dateien, die jede KI vor der Arbeit liest und danach aktualisiert.

| Datei | Was hineinkommt |
|---|---|
| `Start.md` | Was das Projekt ist und wo es steht |
| `Entscheidungen.md` | Was festgelegt wurde, von wem und warum |
| `Offen.md` | Was fehlt oder auf eine Antwort wartet |
| `Regeln.md` | Was in diesem Projekt für alle gilt, auch für KIs |
| `Wissen.md` | Stolperfallen und wie etwas funktioniert |

Kein Server, kein Konto bei uns, keine Bindung. Es ist einfaches Markdown in deinem Repo.

## Einrichten

Öffne dein Projekt in Claude Code, Codex, Cursor oder einem anderen Agenten und füge das ein:

> Lies AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp in der neuesten Release-Fassung und richte es
> in diesem Projekt auf Deutsch ein. Zeig mir vorher, was du ändern willst.

Die KI zeigt dir ihren Plan, wartet auf dein Ja und legt dann die Notizen an. Vorhandene Dateien
überschreibt sie nicht. Du kannst die Dateien aus [`templates/de`](templates/de) auch von Hand kopieren.

## Notizen lesen und bearbeiten

- **DiamondGraph** ([installieren](#app-installieren)): meldet sich mit GitHub an, zeigt die Notizen
  aus allen Repos, die du dafür freigibst, und pusht jede Änderung direkt.
  Die offenen Aufgaben aller Projekte stehen in einer Liste, jede mit einem Feld für deine Antwort. Aufgaben mit Frist stehen oben, dazu kommt auf Wunsch eine Mitteilung (ab App-Version 1.4.0).
- **Obsidian**, jeder Editor oder github.com gehen genauso.

## Regeln für alle Projekte

Ab Version 1.3.0 hilft DiamondGraph bei Regeln, die du nicht in jedem Projekt neu schreiben willst:

- **Je Projekt:** `Regeln.md` im Notizordner. Unter `## Eigene Regeln` steht, was nur hier gilt.
- **Für mehrere Projekte:** `Allgemeine Regeln.md` im Notizordner *eines* Projekts. Jede Überschrift `## …` ist eine Regel.
  Die App bringt sie in die `Regeln.md` deiner Projekte, auch in die dieses Projekts, automatisch oder nach Rückfrage.

```markdown
# Allgemeine Regeln

## Vor jeder Version testen

- Übernahme: nachfragen
- Für: #app

Erst am Gerät prüfen, dann veröffentlichen.
```

`Übernahme` ist `automatisch` oder `nachfragen`. Auch bei `automatisch` fragt die App vorher, wenn ein Projekt noch keine `Regeln.md`
hat, wenn die Regel dort abgelehnt oder geändert wurde oder wenn sie aus einem privaten in ein öffentliches Projekt käme. Entfernt wird eine Regel nie ohne Rückfrage.

`Für` nennt Tags, immer mit `#`. Die Regel kommt dann nur in Projekte, die einen dieser Tags haben. Fehlt das `#`, ignoriert die App
die Zeile und schlägt die Regel allen Projekten vor. Ohne `Für` ist sie für alle Projekte
gedacht, in die du schreiben darfst und die einen Notizordner oder schon eine `Regeln.md` haben. Am einfachsten legst du das alles in der App an. Von Hand stehen die Tags eines Projekts ganz oben in seiner `Regeln.md`:

```markdown
---
tags: [app]
---
```

Beginnt die Datei schon mit einem Block zwischen `---`, ergänze darin nur die Zeile `tags:`. Setz keinen zweiten Block davor.

**Quelle wählen:** Allgemeine Regeln gelten erst, wenn du ihr Projekt in der App ausgewählt hast, unter „Regeln“, „Allgemeine Regeln aus“. Das
machst du auf jedem Gerät einmal und nach dem Abmelden neu. Legst du die erste allgemeine Regel in der App an, hast du auf diesem Gerät damit schon gewählt.
Wer in dieses Projekt schreiben darf, bestimmt die Regeln mit. Nimm also nur eines, bei dem du allen vertraust.

Deine Entscheidungen merkt sich die App im Vermerk `diamondgraph-rules` ganz oben in `Regeln.md`. Eine abgelehnte Regel, die nicht im
Projekt steht, erscheint dort nur als `~` mit Prüfsumme, ohne ihren Titel. Bitte ändere den Vermerk nicht von Hand.

## Bekannte Fehler finden und beheben

Beim Bauen von Apps, Servern, Bots und Spielen passieren fast jedem dieselben Fehler. Wir sammeln sie, allgemein
beschrieben, in einer [Fehlerliste](templates/de/fehler-pruefen/FEHLERLISTE.md): was schiefgeht, wie man es prüft, wie man es behebt. Deine
KI kann dein Projekt damit prüfen und kleine, belegte Fehler gleich beheben, wenn du zustimmst. Hast du das beim Einrichten mit ausgewählt, sag einfach:

> Prüfe das Projekt mit der Fehlerliste und behebe, was klein und belegt ist.

Kommen neue Einträge dazu, erscheint ein neues Release. Beim [Aktualisieren](#aktualisieren) bietet dir die KI an, nur das Neue zu prüfen.
Die Liste ersetzt keine Sicherheitsprüfung durch Fachleute. Offene Sicherheitslücken nennt die KI nur dir und schreibt sie nicht in die Notizen.

**Dir fehlt ein Eintrag?** Schreib uns auf [Discord](https://develtronikstudios.com/discord/), allgemein und ohne Angaben zu einem
Projekt, in dem die Lücke noch offen ist. Lücken in DiamondGraph selbst bitte nicht dort öffentlich beschreiben, sondern an info@develtronikstudios.com schreiben.

## Damit deine App nicht nach KI aussieht

Sagst du nur „Bau mir eine App“, bekommst du den Durchschnitt: lila Verlauf, Emojis, gleiche Karten. Der Skill [app-stil](templates/de/app-stil/SKILL.md)
legt mit dir eine von fünf Richtungen fest (ruhig, Charakter, Atmosphäre, Daten, laut), hält sie in den Notizen fest und baut danach. Du kannst ihn beim Einrichten auswählen. Danach:

> Lege mit mir einen Stil für die App fest und zeig mir zuerst einen Bildschirm.

## App installieren

DiamondGraph ist kostenlos und läuft ab Android 7 und iOS 16.

**Android (geschlossener Test bei Google Play)**

1. Tritt der [Google-Gruppe der Tester](https://groups.google.com/g/diamondgraph-tester) bei.
2. Öffne den [Testlink](https://play.google.com/apps/testing/com.develtronikstudios.diamondgraph) mit demselben Google-Konto und bestätige, dass du Tester werden willst.
3. Installiere die App über den Link zu Google Play auf dieser Seite. Updates kommen danach wie gewohnt über Google Play.

Zeigt der Testlink, dass die App nicht verfügbar ist, prüfe zuerst, ob du mit dem Konto aus Schritt 1 angemeldet
bist. Direkt nach dem Beitritt kann es etwas dauern, bis der Link geht.

**iPhone und iPad:** [DiamondGraph im App Store](https://apps.apple.com/app/id6852128404).

**Mac:** [DiamondGraph für Mac](https://develtronikstudios.com/diamondgraph/mac/), kostenloser Download von unserer Website.

**Windows und Linux:** [DiamondGraph für Windows und Linux](https://develtronikstudios.com/diamondgraph/desktop/), kostenloser Download von unserer Website. Diese beiden Fassungen sind neu und noch wenig erprobt. Der Windows-Installer ist nicht signiert, Windows warnt deshalb beim ersten Start.

### Was in welcher Version steckt

Die nächsten Versionen sind noch nicht in den Stores. Google und Apple müssen sie erst prüfen und freigeben, deshalb kann die Fassung dort älter sein als das, was
diese Anleitung beschreibt. Welche Version du hast, steht in der App ganz unten in den Einstellungen.

| Version | Neu |
|---|---|
| 1.2.1 | Ein Feld für deine Antwort unter jeder Aufgabe, Notizordner je Projekt wählbar |
| 1.3.0 | Regeln für alle Projekte, eigene Regeln je Projekt, Tags, Code mit einem Tipp kopieren |
| 1.4.0 (kommt) | Fristen mit Mitteilung, alle offenen Aufgaben in einer Liste, ein Graph je Projekt |
| 1.5.0 (kommt) | Mac-Fernsteuerung für iPhone und iPad ab iOS 17: Fragen von Claude Code auf deinem Mac beantworten, Musik steuern, Programme öffnen |

Für die Mac-Fernsteuerung brauchst du auf dem Mac ein kleines, kostenloses Gegenstück. Den Link ergänzen wir hier, wenn 1.5.0 erscheint. Es kommt von unserer
Website, nicht aus dem Mac App Store.

Mehr zur App steht auf [develtronikstudios.com/diamondgraph](https://develtronikstudios.com/diamondgraph/).

## Fehler melden

- **In der App:** Einstellungen, dann „Fehler melden“. Das kopiert App-Version und Betriebssystem und öffnet
  unseren Discord-Server. Füge beides in deine Nachricht ein.
- **Ohne die App:** direkt auf [Discord](https://develtronikstudios.com/discord/).

Schreib dazu, was du getan hast, was passiert ist und was du erwartet hast. Ein Screenshot hilft. Der Server ist
für viele lesbar: Poste keine Tokens, keine privaten Notizen und nichts aus privaten Repos.

## Zusatz: eine Karte deines Codes

[graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0, ein eigenständiges Projekt) baut
eine Karte deines Codes. Die KI fragt zuerst die Karte und liest dann nur die nötigen Zeilen. Es läuft
lokal und braucht Bash und `uv` oder `pipx` (unter Windows Git Bash oder WSL). Beim Einrichten wirst du gefragt, ob du es willst.

## Aktualisieren

Nichts aktualisiert sich von selbst, und das ist Absicht: Diese Dateien sagen einer KI, was sie tun
soll, also solltest du jede Änderung vorher sehen. Abonniere die Releases dieses Repos und sag dann:

> Aktualisiere das DiamondGraph-Notizsystem nach AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp in der neuesten Release-Fassung. Zeig mir vorher die Änderungen.

## Bevor du anfängst

- **In einem öffentlichen Repo sind auch deine Notizen öffentlich.** Passwörter, Tokens, persönliche
  Daten und offene Sicherheitslücken gehören nie hinein.
- Die Regeln sagen der KI, dass sie nur committen und pushen soll, wenn du oder deine Projektregeln es erlauben.

## Lizenz

Anleitung, Vorlagen und Skripte in diesem Repo stehen unter der [MIT-Lizenz](LICENSE). Die App
DiamondGraph gehört nicht zu diesem Repo und fällt nicht darunter.
