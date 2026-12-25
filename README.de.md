# DiamondGraph-Anleitung

*[English version](README.md)*

Notizen, die du **und** deine KI-Agenten gemeinsam pflegen, direkt in deinem Git-Repo.

KI-Agenten vergessen zwischen zwei Sitzungen alles. Du erklärst dieselbe Entscheidung noch einmal,
oder die KI baut still etwas, das du längst ausgeschlossen hattest. Dagegen helfen vier kleine
Markdown-Dateien, die jede KI vor der Arbeit liest und danach aktualisiert.

| Datei | Was hineinkommt |
|---|---|
| `Start.md` | Was das Projekt ist und wo es steht |
| `Entscheidungen.md` | Was festgelegt wurde, von wem und warum |
| `Offen.md` | Was fehlt oder auf eine Antwort wartet |
| `Wissen.md` | Stolperfallen und wie etwas funktioniert |

Kein Server, kein Konto bei uns, keine Bindung. Es ist einfaches Markdown in deinem Repo.

## Einrichten

Öffne dein Projekt in Claude Code, Codex, Cursor oder einem anderen Agenten und füge das ein:

> Lies AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp in der neuesten Release-Fassung und richte es
> in diesem Projekt auf Deutsch ein. Zeig mir vorher, was du ändern willst.

Die KI zeigt dir ihren Plan, wartet auf dein Ja und legt dann die Notizen an. Vorhandene Dateien
überschreibt sie nicht. Du kannst die Dateien aus [`templates/de`](templates/de) auch von Hand kopieren.

## Notizen lesen und bearbeiten

- **DiamondGraph** (iPhone und Android, in Entwicklung): meldet sich mit GitHub an, zeigt die Notizen
  aus allen Repos, die du dafür freigibst, und pusht jede Änderung direkt.
- **Obsidian**, jeder Editor oder github.com gehen genauso.

## Zusatz: eine Karte deines Codes

[graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0, ein eigenständiges Projekt) baut
eine Karte deines Codes. Die KI fragt zuerst die Karte und liest dann nur die nötigen Zeilen. Es läuft
lokal und braucht Bash und `uv` oder `pipx` (unter Windows Git Bash oder WSL). Beim Einrichten wirst du gefragt, ob du es willst.

## Aktualisieren

Nichts aktualisiert sich von selbst, und das ist Absicht: Diese Dateien sagen einer KI, was sie tun
soll, also solltest du jede Änderung vorher sehen. Abonniere die Releases dieses Repos und sag dann:

> Aktualisiere das DiamondGraph-Notizsystem. Zeig mir vorher die Änderungen.

## Bevor du anfängst

- **In einem öffentlichen Repo sind auch deine Notizen öffentlich.** Passwörter, Tokens, persönliche
  Daten und offene Sicherheitslücken gehören nie hinein.
- Die Regeln sagen der KI, dass sie nur committen und pushen soll, wenn du oder deine Projektregeln es erlauben.

## Lizenz

Anleitung, Vorlagen und Skripte in diesem Repo stehen unter der [MIT-Lizenz](LICENSE). Die App
DiamondGraph gehört nicht zu diesem Repo und fällt nicht darunter.
