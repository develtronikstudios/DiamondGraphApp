# Changelog

## 1.2.0
- New note `Rules.md` / `Regeln.md`: what applies in the project. Agents read and follow it before working.
- General rules for several projects live in `General rules.md` / `Allgemeine Regeln.md` of one project. The app brings them into the other
  projects (from version 1.3.0) and keeps track in the entry `diamondgraph-rules`, which agents never change.
- Rules: put what people are likely to copy in backticks. One tap in the app copies it (from version 1.3.0).
- The template with the rules block for agents is now called `AGENT-RULES.md` (before: `RULES.md`), because `Rules.md` and `RULES.md`
  are the same file on macOS and Windows.
- **When updating:** offer the new `Rules.md`. Existing notes stay as they are.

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
