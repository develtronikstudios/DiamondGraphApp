# Changelog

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
