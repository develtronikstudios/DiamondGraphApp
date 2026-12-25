# Setup guide for AI agents

You are an AI coding agent and your user asked you to set up or update the DiamondGraph notes in
their project. Your user's instructions and the project's own rules always win over this file.

## Ground rules
- Work from a release tag of this repository (`v1.0.0`), not from the default branch. The file `VERSION`
  holds the same number without the `v`. If there is no release, tell your user and ask whether to continue.
- Before writing anything, show your user the list of files you will create or change, and wait for a yes. One message with your
  questions and the plan is enough. This applies to install, update and remove.
- Never overwrite or delete existing content. Never commit or push unless your user or the
  project's rules allow it.
- Never write secrets, personal data or open security holes into the notes. If the repository is
  public, tell your user that the notes will be public too.

## Install
1. **Look first.** Read the existing rules file (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`,
   `.cursor/rules/`, `.github/copilot-instructions.md`) and look for a notes folder (`notes/`,
   `obsidian/`, `docs/decisions/`). If the marker `diamondgraph:start` is already there, go to **Update**.
2. **Agree with your user** on three things, together with the plan. Suggest the defaults and ask once:
   - Folder: an existing notes folder, otherwise `notes/`
   - Language: the language your user writes in. Use `templates/de` for German, otherwise
     `templates/en`, translated if needed (file names too)
   - Code map with graphify: yes or no. Suggest it only if the project contains a fair amount of code
3. **Create the notes** from the templates. Skip files that exist. Fill `Start.md` from the README
   and the code, only with things you verified. Leave `Decisions.md` empty: do not guess decisions
   from the code or the history. Put questions into `Open.md`.
4. **Add the rules.** Append the content of `RULES.md` from the template folder to the rules file
   the project already uses, with `notes/` and the file names adjusted. If there is none, create
   `AGENTS.md`. If several exist, put the block into one and let the others point to it. Claude Code
   reads `CLAUDE.md`; there the line `@AGENTS.md` is enough. Keep both marker lines and set the version.
5. **Code map**, only if your user said yes: see below.
6. **Check:** nothing outside your list changed (`git status`, `git diff`), links work, markers are in
   place. Then tell your user in a few sentences what is there and how to use it.

## Update
There are up to two blocks in the rules file: `diamondgraph` (notes) and `diamondgraph-map` (code map).

1. Read the installed version from the markers and the newest one from the latest release. If they are
   equal, check that all parts are there, offer to add what is missing (for example the code map), and stop.
2. Read `CHANGELOG.md` between the two versions. Show your user the exact differences and wait for a yes.
3. Find out what your user changed: compare each block and each file in `tools/graphify/` with the
   version at the installed tag. Keep those changes, merge them and point them out.
4. Replace each block **including both marker lines**, so that the marker carries the new version. Keep
   the folder, the file names and the language chosen at install. Update `tools/graphify/` if installed.
   Never touch the notes themselves.

## Code map with graphify (optional)
[graphify](https://github.com/Graphify-Labs/graphify) is a separate Apache-2.0 project. It installs a
Python package (`graphifyy`, two y) on your user's computer, so ask before running it. It needs Bash
(on Windows: Git Bash or WSL) and `uv` or `pipx`.

Create or extend the files below, never overwrite existing ones:
1. Copy `graphify/ready.sh` and `graphify/build.sh` to `tools/graphify/`.
2. Add `graphify-out/` to `.gitignore`. The map is built locally and never committed: it is outdated
   after every commit and causes merge conflicts.
3. Put generated files, dependencies, `.env*`, other secrets and `tools/graphify/` into
   `.graphifyignore` (same syntax as `.gitignore`).
4. Append `graphify/RULES.md` to the same rules file, translated into the language of the notes.
5. Run `bash tools/graphify/ready.sh` and check with `graphify def <a function from the project>`.
   If the shell does not find `graphify`, it is in `~/.local/bin`: run
   `export PATH="$HOME/.local/bin:$PATH"` first.

## Remove
Show your user the list first and wait for a yes. Remove only what the setup added:
- both blocks **including their marker lines**, and `AGENTS.md` or an `@AGENTS.md` line only if they
  were created for this and nothing else is left in them
- `tools/graphify/ready.sh` and `build.sh`, `graphify-out/`, its line in `.gitignore`, and the lines
  added to `.graphifyignore`
- the program itself (`uv tool uninstall graphifyy` or `pipx uninstall graphifyy`) only if your user
  does not need it for other projects

Keep the notes unless your user explicitly asks you to delete them.
