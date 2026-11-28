# Continuity notes (a Claude Code skill)

A chat ends. A session gets deleted. A new one starts knowing nothing. This
skill fixes that by keeping everything a session needs in plain markdown
notes inside the project's repo, updated in the same commit as the work. Any
new session reads them and carries on where the last one stopped.

## What it does

- Tells every session to **read `START-HERE.md` first** (the project's map),
  then the `AGENTS.md` of the part it works on.
- Makes every session **update the notes before saying a task is done**, with
  a short end-of-task checklist.
- Makes every session **save the user's decisions the same turn** into the
  file a future session will read, and say which file.
- Gives templates for the note files and a script that creates them in any
  project.

## The note files it sets up

| File | Holds |
|---|---|
| `CLAUDE.md` | The short rules. Claude Code loads it into every session. |
| `START-HERE.md` | The map: parts, where each runs, how every change goes, rules, where things are written down, still to do. |
| `<part>/AGENTS.md` | One per part: where things are, commands, the part's rules, traps. |
| `DECISIONS.md` | The user's decisions, dated, newest first. |
| `RUN-LOG.md` | One short entry per session that did work. |
| `SERVER-CHANGES.md` | Every change to a live system, with backup and undo. Optional. |

## What's in this repo

```
SKILL.md                 the skill: the rules and the end-of-task check
templates/               CLAUDE.md, START-HERE.md, AGENTS.md, DECISIONS.md,
                         RUN-LOG.md, SERVER-CHANGES.md, memory-fact.md
scripts/install.sh|.ps1  install the skill for you or for one project
scripts/scaffold.sh|.ps1 create the note files in a project
```

## Install

Pick one.

**For you, in every project** (copies to `~/.claude/skills/continuity-notes`):

```bash
git clone <this repo> continuity-notes-skill
bash continuity-notes-skill/scripts/install.sh
```

Windows PowerShell:

```powershell
.\continuity-notes-skill\scripts\install.ps1
```

**For one project, shared with everyone who clones it** (copies to
`<project>/.claude/skills/continuity-notes`, then commit it there):

```bash
bash continuity-notes-skill/scripts/install.sh --project /path/to/project
```

```powershell
.\continuity-notes-skill\scripts\install.ps1 -Project C:\path\to\project
```

**By hand:** copy `SKILL.md`, `templates/` and `scripts/` into a folder
named `continuity-notes` under `~/.claude/skills/` or `<project>/.claude/skills/`.

Start a new Claude Code session after installing. The skill loads by itself
when it's relevant (its description says when), or ask for it by name.

## Use

**Set up a project's notes.** In a session opened in the project, say:

> Set up continuity notes here.

Or run the script yourself:

```bash
bash ~/.claude/skills/continuity-notes/scripts/scaffold.sh . --part app --part api --server
```

```powershell
& "$HOME\.claude\skills\continuity-notes\scripts\scaffold.ps1" -Project . -Part app,api -Server
```

The script never overwrites a file. If the project already has a `CLAUDE.md`,
it appends the rules block once. Then fill the `TODO` lines (Claude can do it
from the repo) and commit.

**Give it to any session.** Once the notes exist, a new session finds
`CLAUDE.md` on its own. To be sure, start with:

> Read START-HERE.md, then carry on with what's in "Still to do".

**Every day after that**, nothing special: the session follows the rules.
When you decide something ("from now on, always ..."), it writes it to the
right file and tells you which. Before it says "done", it updates the notes.

## Without the skill installed

The note files work on their own: `CLAUDE.md` carries the rules, so any
session in that project follows them even if this skill isn't installed. The
skill adds the end-of-task checklist, the templates, and the setup script.

## Claude's memory folder

Claude Code also keeps per-user memory (`~/.claude/projects/<project>/memory/`).
It lives on one machine and one account, so this skill treats it as a pointer
cache only: the rule goes in the repo first, and a memory file points to it
(`templates/memory-fact.md`).
