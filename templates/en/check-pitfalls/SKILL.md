---
name: check-pitfalls
description: Checks the project against a list of common mistakes in apps, servers, bots and games, and fixes what it can prove. Use when the user wants the project checked for bugs or security holes, before a release, and after the list got new entries.
---
# Check for known pitfalls

The list is in `PITFALLS.md` next to this file. Every entry has an ID, what goes wrong, how to check it and how to fix it.
It is a starting point, not proof that a project is free of bugs or secure. Say so in your result.

## Steps

1. Get the latest state from Git. Skip this without a remote. If it fails because of local changes, stop and say so; changes from a setup you just did do not count. Read the project's rules and notes,
   above all `Decisions.md`: something that looks like a mistake may be a decision.
2. Pick the sections and entries that fit the project (see `When` in the list) and name the ones you skip. In `Knowledge.md`, look for the line
   `Pitfalls checked up to <version>`: if it exists and the user did not ask for a full check, look at entries with a higher
   `since` version, at code that changed since that date, and at sections skipped back then that fit now.
3. Check each entry **in the code**, and by trying it out where that is safe (locally, with test data, never against live
   systems or other people's servers). For every hit note file and line, how it happens and how sure you are: *tried out*, *read in
   the code* or *suspected*. What you cannot try out, such as a real phone or a screen reader, check in the code and name as an exception. No hit without a place in the code.
4. **Fix right away**, if the user agreed to fixes, what is proven, small and easy to undo. First write a test that fails because
   of exactly this bug, then fix it, then run the project's tests. Fix the five most serious ones first, then show the result and
   ask whether to go on. If you had to choose a value, such as a limit, name it. One topic per commit, if you may commit.
5. **Ask first** if the fix changes normal use or the format of existing data, touches sign-in, prices or legal texts, needs a new
   dependency or service, or affects a live system. Honest error messages and protection against
   overwriting data do not count as a change of normal use. Never delete, publish, deploy or revoke a key on your own.
6. Look for the same pattern in the rest of the project before you call an entry done.
7. Report: what was fixed, what needs a decision, what is only suspected, what you did not check. Most serious first.

## Where findings go

- **Open security holes:** only to your user in the chat. Never into notes, commit messages, issues or public pull requests.
  Keep commit messages and test names neutral. In a public repository, ask before pushing the fix and test for a hole.
  If holes stay open, suggest that your user writes them down in a private place.
- **A real key or password in the repository:** tell your user at once. It has to be revoked at the provider. Deleting the
  file is not enough, because it stays in the history. Never print the value.
- Questions and bugs that are no security risk go to `Open.md`, lessons to `Knowledge.md`.
- When you are done, set the line `Pitfalls checked up to <version> on <YYYY-MM-DD>, skipped: <sections or entries>` in `Knowledge.md`. The version is at the top of `PITFALLS.md`.
  Only do this if all other entries were checked. Never name an open hole there.
