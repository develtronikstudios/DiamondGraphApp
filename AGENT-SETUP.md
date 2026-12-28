# Setup guide for AI agents

You are an AI coding agent and your user asked you to set up or update the DiamondGraph notes in
their project. Your user's instructions and the project's own rules always win over this file.

## Ground rules
- Work from a release tag of this repository (`v1.4.1`), not from the default branch. The file `VERSION`
  holds the same number without the `v`. If there is no release, tell your user and ask whether to continue with the
  default branch (update: compare with `VERSION` there). In that case add the commit to the markers,
  for example `1.0.0+30ce535`, so that a later update knows what was installed.
- Before writing anything, show your user the list of files you will create or change with a short summary
  of each change, and wait for a yes. One message with your questions and the plan is enough, including
  the question about a missing release. This applies to install, update and remove.
- Never overwrite or delete existing content. Never commit or push unless your user or the
  project's rules allow it.
- Never write secrets, personal data or open security holes into the notes. If the repository is
  public, tell your user that the notes will be public too. If there is no remote or you cannot tell,
  say it as a condition ("if this ever becomes public ...").

## Install
1. **Look first.** Read the existing rules file (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`,
   `.cursor/rules/`, `.github/copilot-instructions.md`) and look for a notes folder (`diamondgraph/`,
   `notes/`, `obsidian/`, `docs/decisions/`). If the marker `diamondgraph:start` is already there, go to **Update**.
2. **Agree with your user** on three things, together with the plan. Suggest the defaults and ask once:
   - Folder: keep an existing notes folder, otherwise `notes/`. The app finds `diamondgraph/`, `notes/` and `obsidian/` at
     the top level by itself; any other folder can be chosen per project in the app settings
   - Language: the language your user writes in. Use `templates/de` for German, otherwise
     `templates/en`, translated if needed (file names too). Do not translate the words the app looks for: use
     `Waiting for`/`Wartet auf` and `Answer`/`Antwort` in every language. The same goes for the file names `Rules.md`/`Regeln.md` and
     `General rules.md`/`Allgemeine Regeln.md`, their headings `General rules`/`Allgemeine Regeln`, and `Adoption`/`Übernahme`, `automatic`/`automatisch`,
     `ask`/`nachfragen`, `For`/`Für`
   - Code map with graphify: yes or no. Suggest it only if the project has more code than an
     agent can read in one go (rule of thumb: over 20 source files), otherwise mention it in one sentence
3. **Create the notes** from the templates. Leave existing files as they are; you may offer to
   add missing sections. If `Open.md` has the heading "Waiting for an answer" or "Wartet auf eine Antwort", offer to rename
   only that line to "Open questions" or "Offene Fragen": the app would read it as a name. Fill `Start.md` from the README
   and the code, only with things you verified; leave out what you cannot verify. Leave `Decisions.md` empty: do not guess decisions
   from the code or the history. Put questions into `Open.md`.
   Leave `Rules.md` empty as well, unless your user tells you a rule. Tell them that once this file exists, the app may bring in general
   rules set to `automatic`, but only from the project they chose as the source in the app (once per device). Do not create `General rules.md` yourself: it belongs in one project only and your user decides which one.
4. **Add the rules.** Append the content of `AGENT-RULES.md` from the template folder to the rules file
   the project already uses, with `notes/` and the file names adjusted.
   - Exactly one rules file: append to it, whatever it is called.
   - Several: put the block into one and let the others point to it.
   - None: create `AGENTS.md`, and if your user works with Claude Code also a `CLAUDE.md` with the single
     line `@AGENTS.md`, because Claude Code reads `CLAUDE.md`.

   Keep both marker lines. The version in them must match the release you installed from.
   If the rules file already points to `Rules.md`/`Regeln.md` (the app adds a section `## Rules (DiamondGraph)` or `## Regeln (DiamondGraph)`), leave that alone.
5. **Skill for tidying up** (optional, offer it in one sentence): copy `notizen-aufraeumen/` (German) or `tidy-notes/` from the
   template folder to where the agent looks for skills, `.claude/skills/` for Claude Code. Adjust the folder and file
   names in it. If the agent has no skills, skip it. Never overwrite a skill of the same name.
6. **Check for known pitfalls** (optional, offer it in one sentence): a list of common mistakes, with a
   skill that checks the project and fixes what it finds. Copy the folder `fehler-pruefen/` (German) or `check-pitfalls/` from the
   template folder, both files, to where the agent looks for skills. If the agent has no skills, copy it to `tools/` and mention the path in one line below the notes block.
   For other languages, use the English folder and leave it in English. Adjust the note names in it, and never overwrite a skill of the same name.
   Ask in the same message whether you should run the check **now**, and whether you may fix small, proven findings right away.
   Do not ask again what your user has already answered. If yes, finish the setup first and then follow the `SKILL.md`. Its rules about where findings go always apply.
7. **Skill for the style** (optional, offer it in one sentence, only if the project has an interface): copy `app-stil/` (German) or `app-style/` from
   the template folder to where the agent looks for skills. If the agent has no skills, skip it. Adjust the note names in it, never overwrite a skill of the same name, and do not
   redesign anything during setup.
8. **Code map**, only if your user said yes: see below.
9. **Check:** nothing outside your list changed (`git status -uall`, and `git diff` for files
   that existed before), links work, markers are in place. Then tell your user in a few sentences what is
   there, how to use it and that nothing is committed yet (if so).

## Update
There are up to two blocks in the rules file: `diamondgraph` (notes) and `diamondgraph-map` (code map).

1. Read the installed version from the markers and the newest one from the latest release. If they are
   equal (same version, and the same commit if the marker has one), check that all parts are there, offer to add what is missing (for example the code map), and stop.
2. Read `CHANGELOG.md` between the two versions. Show your user the exact differences and wait for a yes.
3. Find out what your user changed: compare each block and each file in `tools/graphify/` with the
   version at the installed tag or commit. Up to 1.1.0 the template of the notes block was called `RULES.md`. If you cannot find the
   installed version, say so, treat every difference as your user's change and ask before you replace it. If a block was translated, compare the meaning, not the text. Keep those changes, merge them and point them out.
4. Replace each block **including both marker lines**, so that the marker carries the new version. Keep
   the folder, the file names and the language chosen at install. Update `tools/graphify/` if installed.
   If the tidy-up skill or the style skill is installed, compare and merge it the same way; if not, offer it (the style skill only if there is an interface).
   Offer note templates that are new since the installed version, such as `Rules.md`. Leave the file alone if it is already there.
5. If the pitfalls check is installed (also look in `tools/`), replace its list (`PITFALLS.md`/`FEHLERLISTE.md`) but keep entries and changes your user made, and merge the `SKILL.md` like the other skill;
   if not, offer it. If the list has entries that are newer than the last check, name them and offer to check these and the code changed since then, and to fix small, proven findings right away. If there was no check yet, offer a full one.

Never touch the notes themselves, except for a change the changelog names, what the pitfalls check writes according to its `SKILL.md`, and what your user agreed to.

## Code map with graphify (optional)
[graphify](https://github.com/Graphify-Labs/graphify) is a separate Apache-2.0 project. It installs a
Python package (`graphifyy`, two y) on your user's computer, so ask before running it. It needs Bash
(on Windows: Git Bash or WSL) and `uv` or `pipx`. The version is pinned in `ready.sh` to the one we tested.

- **Neither `uv` nor `pipx` installed:** ask your user whether to install `uv`
  ([instructions](https://docs.astral.sh/uv/getting-started/installation/)). If not, skip this whole section:
  no scripts and no map rules in the project.
- **Python:** graphify needs Python 3.11.5 or newer. `uv` downloads a suitable one by itself (tell your
  user); with `pipx` it has to be installed already.
- **ripgrep (`rg`)** is optional. Without it, `graphify callers` warns that it may miss callers.

Create or extend the files below, never overwrite existing ones:
1. Copy `graphify/ready.sh` and `graphify/build.sh` to `tools/graphify/`.
2. Add `graphify-out/` to `.gitignore`. The map is built locally and never committed: it is outdated
   after every commit and causes merge conflicts.
3. Put generated files, dependencies, `.env*`, other secrets and `tools/graphify/` into
   `.graphifyignore` (same syntax as `.gitignore`).
4. Append `graphify/RULES.md` (German: `graphify/RULES.de.md`) to the same rules file, translated if the
   notes are in another language.
5. Run `bash tools/graphify/ready.sh` and check with `graphify def <a function from the project>`.
   If the shell does not find `graphify`, it is in `~/.local/bin`: run
   `export PATH="$HOME/.local/bin:$PATH"` first.

## If your user has a problem with the app
Point them to "Report a problem" in the app settings or to https://develtronikstudios.com/discord/. You may draft the report: what they did, what
happened, what they expected, app version and OS version. Never put tokens, private notes or repository contents into it, and
let your user post it.

## Remove
Show your user the list first and wait for a yes. Remove only what the setup added, plus the app's section if they agree:
- both blocks **including their marker lines**
- the skills `notizen-aufraeumen/` or `tidy-notes/`, `app-stil/` or `app-style/` and `fehler-pruefen/` or `check-pitfalls/`, if the setup added them, also in `tools/`, and the line below the notes block that points there
- the section `## Rules (DiamondGraph)` or `## Regeln (DiamondGraph)`, which the app may have added: ask about it separately
- `tools/graphify/ready.sh` and `build.sh`, `graphify-out/`, its line in `.gitignore`, and the lines
  added to `.graphifyignore`
- files that are empty after that (`AGENTS.md`, `CLAUDE.md`, `.gitignore`, `.graphifyignore`). If `AGENTS.md` goes, the
  line `@AGENTS.md` in `CLAUDE.md` goes too, and `CLAUDE.md` itself if nothing else is in it
- the program itself (`uv tool uninstall graphifyy` or `pipx uninstall graphifyy`) only if your user
  does not need it for other projects. A Python that `uv` downloaded stays; mention it

Keep the notes unless your user explicitly asks you to delete them. Afterwards check with
`git status -uall` and search for leftover markers (`diamondgraph:` and `diamondgraph-map:`). The entry `diamondgraph-rules` in the
notes belongs to the app and stays. Tell your user that agents no longer
read the notes on their own (if the app's section stayed, they still read the rules), and whether the notes are committed.
