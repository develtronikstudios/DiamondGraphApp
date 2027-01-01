# Changelog

## 1.4.1
- Eight new entries in the list of pitfalls about security: IN11 (extra fields are saved), IN12 (users decide what the server fetches),
  IN13 (files are only checked by their name), AU9 (CSRF), AU10 (CORS), AU11 (webhooks), WE8 (open cloud database or storage) and AI4 (AI with too many rights).
- Extended: AI1 (foreign text that imitates the markers of the prompt).
- **When updating:** if the skill `check-pitfalls` / `fehler-pruefen` is installed, offer to check the new entries.

## 1.4.0
- New optional skill `app-style` / `app-stil`: agrees with you on one of five style directions for your app and records it in the notes, so that it does not
  look like every other AI-made app. Idea from a reel by [@timbuildingapps](https://www.instagram.com/reel/DhOohfNNjyS/).
- New entry in the list of pitfalls: UI8.
- **When updating:** offer the new skill if the project has an interface. Never redesign anything without asking.

## 1.3.0
- New: a list of common mistakes and gaps, in [English](templates/en/check-pitfalls/PITFALLS.md) and
  [German](templates/de/fehler-pruefen/FEHLERLISTE.md), with how to check and fix each one. The optional skill `check-pitfalls` / `fehler-pruefen`
  works through it and fixes small, proven findings if you agree. Open security holes are only told to you, never written into the notes.
- The list grows with every release. **When updating:** offer the skill if it is missing. If it is installed, offer to check the new entries.
- New entries in this version: all of them (first version of the list).

## 1.2.0
- New note `Rules.md` / `Regeln.md`: what applies in the project. Agents read and follow it before working.
- General rules for several projects live in `General rules.md` / `Allgemeine Regeln.md` of one project. The app brings them into
  your projects (from version 1.3.0) and keeps track in the entry `diamondgraph-rules`, which agents never change.
  They only apply from a project you chose in the app, once on every device and again after signing out. Creating the first general rule in the app counts as choosing.
  A declined rule that is not in the project is stored in `diamondgraph-rules` only as `~` and a checksum, not with its title.
- Rules: put what people are likely to copy in backticks. When reading a note in the app, one tap copies it (from version 1.3.0).
- The template with the rules block for agents is now called `AGENT-RULES.md` (before: `RULES.md`), because `Rules.md` and `RULES.md`
  are the same file on macOS and Windows.
- **When updating:** offer the new `Rules.md` and a link to it in `Start.md`. Other existing notes stay as they are.

## 1.1.0
- Rules: tasks are sorted by whose turn it is (`## Waiting for <name>`), people answer right below a task, agents look for
  those answers, act on them and never write or change them. The app separates tasks and has an answer field from version 1.2.1.
- Templates: the heading "Waiting for an answer" / "Wartet auf eine Antwort" is now "Open questions" / "Offene Fragen". The app
  reads the words after "Waiting for" as a name and would list those tasks as somebody else's.
  **When updating:** if the old heading is still in the notes, offer to rename only that line. Keep everything below it.
- New optional skill `tidy-notes` / `notizen-aufraeumen`: compares the notes with the project and corrects what is outdated.
- Setup recognises an existing `diamondgraph/` folder.
- README: how to install the app and report problems.

## 1.0.0
- First version: shared notes, rules for AI agents, optional code map with graphify.
