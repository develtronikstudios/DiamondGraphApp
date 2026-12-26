# DiamondGraph Guide

*[Deutsche Fassung](README.de.md)*

Notes that you **and** your AI coding agents keep together, right inside your Git repository.

AI agents forget everything between sessions. You explain the same decision again, or the agent
quietly builds something you already ruled out. This guide fixes that with five small Markdown files
that every agent reads before it starts and updates when it is done.

| File | What goes in |
|---|---|
| `Start.md` | What the project is and where it stands |
| `Decisions.md` | What was decided, by whom and why |
| `Open.md` | What is missing or waiting for an answer |
| `Rules.md` | What applies to everyone in this project, AI agents included |
| `Knowledge.md` | Pitfalls and how things work |

No server, no account with us, no lock-in. It is plain Markdown in your repo.

## Set it up

Open your project in Claude Code, Codex, Cursor or another agent and paste this:

> Read AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp at the latest release and set it up in this
> project. Show me what you will change before you write anything.

The agent shows you its plan, waits for your yes, and then creates the notes. It does not overwrite
existing files. You can also copy the files from [`templates/en`](templates/en) by hand.

## Read and edit the notes

- **DiamondGraph** ([install](#install-the-app)): signs in with GitHub, shows the notes from
  every repository you share with it and pushes every change directly.
  Every task has a field for your answer (app version 1.2.1 or newer). Tasks under `## Waiting for <name>` are listed separately.
- **Obsidian**, any editor, or github.com work just as well.

## Rules for all projects

From version 1.3.0, DiamondGraph helps with rules you do not want to write again in every project:

- **Per project:** `Rules.md` in the notes folder. `## Own rules` holds what applies only here.
- **For several projects:** `General rules.md` in the notes folder of *one* project. Every heading `## …` is a rule.
  The app brings them into the `Rules.md` of the other projects, automatically or after asking.

```markdown
# General rules

## Test before every release

- Adoption: ask
- For: #app

Check on a real device first, then publish.
```

`Adoption` is `automatic` or `ask`. `For` names tags: the rule only goes to projects whose `Rules.md` has one of them at the
top, for example `tags: [app]`. Without `For` it applies everywhere. The easiest way to set up both is in the app.

Whoever may write to the project with the general rules has a say in them.

## Install the app

DiamondGraph is free and needs Android 7 or iOS 16, or newer.

**Android (closed test on Google Play)**

1. Join the [Google Group for testers](https://groups.google.com/g/diamondgraph-tester).
2. Open the [test link](https://play.google.com/apps/testing/com.develtronikstudios.diamondgraph) with the same Google account and confirm that you want to become a tester.
3. Install the app through the Google Play link on that page. Updates then arrive through Google Play as usual.

If the test link says the app is not available, first check that you are signed in with the account from step 1.
Right after joining, it can take a while until the link works.

**iPhone:** the app will be in the App Store as soon as Apple has approved it.

There is more about the app at [develtronikstudios.com/diamondgraph](https://develtronikstudios.com/diamondgraph/).

## Report a problem

- **In the app:** Settings, then “Report a problem”. This copies the app version and OS version and opens our
  Discord server. Paste both into your message.
- **Without the app:** go straight to [Discord](https://develtronikstudios.com/discord/).

Tell us what you did, what happened and what you expected. A screenshot helps. Many people can read the server:
do not post tokens, private notes or anything from private repositories.

## Optional: a map of your code

[graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0, a separate project) builds a map
of your code. Agents ask the map first and then read only the lines they need. It runs locally and
needs Bash plus `uv` or `pipx` (on Windows: Git Bash or WSL). The setup asks whether you want it.

## Update

Nothing updates itself, on purpose: these files tell an AI what to do, so you should see every
change first. Watch this repository for releases, then tell your agent:

> Update the DiamondGraph notes setup, following AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp. Show me the changes first.

## Before you start

- **In a public repository your notes are public too.** Never put passwords, tokens, personal data
  or open security holes into them.
- The rules tell agents to commit and push only if you or your project's rules allow it.

## License

The guide, templates and scripts in this repository are under the [MIT License](LICENSE). The
DiamondGraph app is not part of this repository and not covered by it.
