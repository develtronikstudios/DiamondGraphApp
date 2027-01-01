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
  It lists the open tasks of all projects, each with a field for your answer, tasks with a deadline first, with a notification if you like (from app version 1.4.0).
- **Obsidian**, any editor, or github.com work just as well.

## Rules for all projects

From version 1.3.0, DiamondGraph helps with rules you do not want to write again in every project:

- **Per project:** `Rules.md` in the notes folder. `## Own rules` holds what applies only here.
- **For several projects:** `General rules.md` in the notes folder of *one* project. Every heading `## …` is a rule.
  The app brings them into the `Rules.md` of your projects, including this one, automatically or after asking.

```markdown
# General rules

## Test before every release

- Adoption: ask
- For: #app

Check on a real device first, then publish.
```

`Adoption` is `automatic` or `ask`. Even with `automatic` the app asks first if a project has no `Rules.md` yet, if the rule was
declined or changed there, or if it would go from a private project into a public one. It never removes a rule without asking.

`For` names tags, always with `#`. The rule then only goes to projects that have one of these tags. If the `#` is missing, the app ignores
the line and offers the rule to every project. Without `For` it is meant for every
project you can write to that has a notes folder or already has a `Rules.md`. The easiest way to set all this up is in the app. By hand, a project's tags go at the very top of its `Rules.md`:

```markdown
---
tags: [app]
---
```

If the file already starts with a block between `---` lines, only add the `tags:` line to it. Do not put a second block above it.

**Choose the source:** general rules only apply once you have chosen their project in the app, under “Rules”, “General rules from”. You do
this once on every device, and again after signing out. If you create the first general rule in the app, you have already chosen on that device.
Whoever may write to that project has a say in the rules, so only choose one where you trust everyone.

The app keeps track of your decisions in the entry `diamondgraph-rules` at the top of `Rules.md`. A rule you declined and that is not in the project only
appears there as `~` and a checksum, without its title. Please do not edit this entry by hand.

## Find and fix known mistakes

The same mistakes happen to almost everyone who builds apps, servers, bots and games. We collect them, described
in general terms, in a [list of pitfalls](templates/en/check-pitfalls/PITFALLS.md): what goes wrong, how to check it, how to fix it. Your AI
can check your project with it and fix small, proven mistakes right away if you agree. If you chose this during setup, just say:

> Check the project with the list of pitfalls and fix what is small and proven.

When there are new entries, there is a new release. During an [update](#update) the AI offers to check only what is new.
The list does not replace a security review by experts. The AI tells open security holes only to you and does not write them into the notes.

**Is an entry missing?** Tell us on [Discord](https://develtronikstudios.com/discord/), in general terms and without details about a
project where the hole is still open. Please do not describe holes in DiamondGraph itself there in public, write to info@develtronikstudios.com instead.

## So your app does not look AI-made

If you only say "build me an app", you get the average: purple gradient, emojis, equal cards. The skill [app-style](templates/en/app-style/SKILL.md)
agrees with you on one of five directions (calm, character, atmosphere, data, loud), records it in the notes and builds from there. You can choose it during setup. Then say:

> Agree on a style for the app with me and show me one screen first.

## Install the app

DiamondGraph is free and needs Android 7 or iOS 16, or newer.

**Android (closed test on Google Play)**

1. Join the [Google Group for testers](https://groups.google.com/g/diamondgraph-tester).
2. Open the [test link](https://play.google.com/apps/testing/com.develtronikstudios.diamondgraph) with the same Google account and confirm that you want to become a tester.
3. Install the app through the Google Play link on that page. Updates then arrive through Google Play as usual.

If the test link says the app is not available, first check that you are signed in with the account from step 1.
Right after joining, it can take a while until the link works.

**iPhone and iPad:** [DiamondGraph in the App Store](https://apps.apple.com/app/id6852128404).

**Mac:** [DiamondGraph for Mac](https://develtronikstudios.com/diamondgraph/mac/), a free download from our website.

**Windows and Linux:** [DiamondGraph for Windows and Linux](https://develtronikstudios.com/diamondgraph/desktop/), a free download from our website. These two versions are new and have seen little testing so far. The Windows installer is not signed, so Windows shows a warning on first start.

### What is in which version

The next versions are not in the stores yet. Google and Apple have to review them first, so what you get there now may be older than what this guide describes.
You can see the version of your app at the bottom of the settings.

| Version | New |
|---|---|
| 1.2.1 | A field for your answer below every task, choose the notes folder for each project |
| 1.3.0 | Rules for all projects, own rules for each project, tags, copy code with one tap |
| 1.4.0 (coming) | Deadlines with a notification, all open tasks in one list, a graph for each project |
| 1.5.0 (coming) | Mac remote for iPhone and iPad with iOS 17: answer Claude Code requests on your Mac, control music, open apps |

The Mac remote needs a small free companion app on your Mac. We will link it here when 1.5.0 is released. It will come from our website, not from the Mac App Store.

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

> Update the DiamondGraph notes setup, following AGENT-SETUP.md in https://github.com/develtronikstudios/DiamondGraphApp at the latest release. Show me the changes first.

## Before you start

- **In a public repository your notes are public too.** Never put passwords, tokens, personal data
  or open security holes into them.
- The rules tell agents to commit and push only if you or your project's rules allow it.

## License

The guide, templates and scripts in this repository are under the [MIT License](LICENSE). The
DiamondGraph app is not part of this repository and not covered by it.
