---
name: tidy-notes
description: Compares the project notes in notes/ and the README with the real state of the project and corrects what is outdated. Use when the user wants the notes tidied, checked or updated, for example once a month or before a release.
---
# Tidy the notes

Goal: nobody who reads the notes gets a wrong picture. Correct things, do not rewrite them.

## Steps

1. Get the latest state from Git. If local changes prevent that, stop and say so. Then read `Start.md`, `Decisions.md`,
   `Open.md`, `Knowledge.md` and, if it exists, `Rules.md` in `notes/` completely.
2. Check every statement that can be checked against its source:
   - versions against the project files
   - files, folders, commands and links that are mentioned: do they still exist?
   - statements about behaviour: against the code
   - "done", "open", "not yet": against the Git history
   - the notes against each other: does `Knowledge.md` contradict a newer decision?
3. In files that `Start.md` links to, check only versions, paths, commands, contradictions to decisions and places that
   say "not yet", "missing", "open" or "status".
4. Look for answers in `Open.md` and act on them according to the project rules. Ask for confirmation before anything that
   publishes, costs money or deletes.

## What may be changed

- **Correct directly:** whatever can be proven.
- **`Open.md`:** remove finished points only with proof. A test by people counts as done only when they say so.
- **`Decisions.md`:** never delete or reinterpret. Mark what is outdated with "replaced on …".
- **Answers** written by people and **`Rules.md`**: never change them. Put outdated rules into `Open.md` as a question.
- **Contradictions you cannot resolve:** do not guess, add a question to `Open.md`. If something merely cannot be checked, only
  mention it in your result.
- Shorten duplicates to one place and link to it.
- Change the status date in `Start.md` only when the whole paragraph has been checked.
- Changelogs and old reports are history and stay as they are.
- Passwords, tokens, private details or open security holes in the notes: remove them and say so without repeating them. Add that
  they stay visible in the Git history, so credentials have to be renewed.

## Result

Commit and push only if the user or the project's rules allow it. Then say briefly what was wrong and is corrected, which questions
are new and what could not be checked. If everything was right, one sentence is enough.
