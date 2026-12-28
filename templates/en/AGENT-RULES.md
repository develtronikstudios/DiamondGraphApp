<!-- diamondgraph:start 1.4.1 -->
## Project notes

Decisions, open points and project knowledge live in `notes/` as plain Markdown. It is the one shared
place for people and AI agents.

- **Before working:** get the latest state from Git, then read `notes/Start.md`, `notes/Decisions.md`
  and `notes/Open.md`, and `notes/Knowledge.md` when needed. Decisions are binding; do not quietly
  build something else.
- **Rules:** if `notes/Rules.md` exists, read and follow it before working. Under `## General rules` the DiamondGraph app
  (version 1.3.0 or newer) enters rules that apply to several projects. New or changed rules are for people to
  decide. Never change or delete the `diamondgraph-rules` entry at the very top of the file by hand; `~` with a
  checksum stands for a rule that was declined.
- **After working, in the same commit:** add new decisions at the top of `Decisions.md` (date, who,
  what, why), remove finished points from `Open.md` and add new ones, put pitfalls into `Knowledge.md`.
- Commit and push only if the user or the project's rules allow it.
- Only record decisions a person really made. Your own suggestions go into `Open.md` as a question.
- When a decision is replaced, mark the old one "replaced on …" instead of deleting it.
- **Whose turn it is:** tasks in `Open.md` go under `## Waiting for <name>` (without brackets, e.g. `## Waiting for Alex`; two names or “both” work too). For a
  single task use `- [ ] Waiting for <name>: …`. Tasks that belong to nobody go under other headings.
  One task per question, so that each one gets its own answer.
- **Answers:** people answer right below the task: `  - Answer (name, YYYY-MM-DD): …`. Look for answers before
  working, act on them, then remove the task; real decisions go into `Decisions.md`. Ask for confirmation before
  anything that publishes, costs money or deletes. Never write or change answers yourself.
- **Backticks for copying:** put whatever someone is likely to copy (commands, addresses, names, short texts) in single
  backticks in the notes, several lines as a code block. In the app, one tap copies it.
- Do not write things down twice. If a file in the repo already covers it, link to it.
- **Never write down:** passwords, tokens, keys or where they are stored, data of users or testers,
  private details, open security holes.
<!-- diamondgraph:end -->
