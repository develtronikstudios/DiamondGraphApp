# DiamondGraph Guide

*[Deutsche Fassung](README.de.md)*

Notes that you **and** your AI coding agents keep together, right inside your Git repository.

AI agents forget everything between sessions. You explain the same decision again, or the agent
quietly builds something you already ruled out. This guide fixes that with four small Markdown files
that every agent reads before it starts and updates when it is done.

| File | What goes in |
|---|---|
| `Start.md` | What the project is and where it stands |
| `Decisions.md` | What was decided, by whom and why |
| `Open.md` | What is missing or waiting for an answer |
| `Knowledge.md` | Pitfalls and how things work |

No server, no account with us, no lock-in. It is plain Markdown in your repo.

## Set it up

Open your project in Claude Code, Codex, Cursor or another agent and paste this:

> Read AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp at the latest release and set it up in this
> project. Show me what you will change before you write anything.

The agent shows you its plan, waits for your yes, and then creates the notes. It does not overwrite
existing files. You can also copy the files from [`templates/en`](templates/en) by hand.

## Read and edit the notes

- **DiamondGraph** (iPhone and Android, in development): signs in with GitHub, shows the notes from
  every repository you share with it and pushes every change directly.
- **Obsidian**, any editor, or github.com work just as well.

## Optional: a map of your code

[graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0, a separate project) builds a map
of your code. Agents ask the map first and then read only the lines they need. It runs locally and
needs Bash plus `uv` or `pipx` (on Windows: Git Bash or WSL). The setup asks whether you want it.

## Update

Nothing updates itself, on purpose: these files tell an AI what to do, so you should see every
change first. Watch this repository for releases, then tell your agent:

> Update the DiamondGraph notes setup. Show me the changes first.

## Before you start

- **In a public repository your notes are public too.** Never put passwords, tokens, personal data
  or open security holes into them.
- The rules tell agents to commit and push only if you or your project's rules allow it.

## License

The guide, templates and scripts in this repository are under the [MIT License](LICENSE). The
DiamondGraph app is not part of this repository and not covered by it.
