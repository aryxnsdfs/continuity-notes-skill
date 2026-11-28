---
name: continuity-notes
description: Keeps a project's knowledge in plain markdown notes inside the repo (CLAUDE.md, START-HERE.md, per-part AGENTS.md, DECISIONS.md, RUN-LOG.md, SERVER-CHANGES.md) so any new session can carry on where the last one stopped, even after old chats are deleted. Use at the start of every session in a project that has START-HERE.md or a CLAUDE.md that says "read START-HERE.md first"; before saying any task is done (the end-of-task notes check); whenever the user states a rule, preference, correction or decision that should outlive the chat ("from now on", "always", "never", "remember", "save this"); after any change to a server or live system; and when the user asks to set up, add or bootstrap "continuity notes", "handover notes", "project notes" or "a START-HERE" in a project.
---

# Continuity notes

A chat is temporary. The repo is not. Everything a future session needs to
know lives in markdown files in the repo, committed with the work. A new
session reads them and carries on. Nothing important lives only in a chat.

## The files

| File | Holds | Changes when |
|---|---|---|
| `CLAUDE.md` | The short rules: read START-HERE first, update notes after every task, save decisions the same turn. Loaded into every session automatically. | Rarely. |
| `START-HERE.md` | The map: what this project is, its parts and where each runs, how every change goes, the rules, "Where things are written down", "Still to do". | Every task that changes any of these. |
| `<part>/AGENTS.md` | One per part (app, service, site): what it is, where things are, commands, rules for this part, traps. | Every task in that part. |
| `DECISIONS.md` | The user's decisions and preferences, newest first, dated, with the user's words. | The same turn the user decides something. |
| `RUN-LOG.md` | One short dated entry per session or run: what was done, what's left. | End of every session that did work. |
| `SERVER-CHANGES.md` | Every change made by hand to a live system (server, DNS, cloud, store listing), newest first. Setting names only, never values. | The same day as the change. |
| Playbooks, briefs, READMEs | How to do one kind of work (a method the user taught). | When the method changes. |

Not every project needs every file. `CLAUDE.md` and `START-HERE.md` are the
minimum. Add `AGENTS.md` per part once a part has more than a few lines of
its own notes. Add `SERVER-CHANGES.md` the first time a live system changes.

Templates for all of these are in `templates/` next to this file. To create
them in a project, run `scripts/scaffold.sh <project-folder>` (or
`scripts/scaffold.ps1`). It never overwrites a file that exists.

## The rules

1. **Start every session by reading the notes.** `START-HERE.md` first, then
   the `AGENTS.md` of the part you were asked about, then any playbook its
   "Where things are written down" table points to for this kind of work.
   Don't search the whole codebase for what the notes already say.
2. **Work in the real repo.** A git clone, on the branch the notes name. Pull
   at the start. Never work in a zip or a copied folder: its notes never
   reach anyone.
3. **Save the user's decisions the same turn.** When the user gives a rule, a
   preference, a correction, a method or a decision that should outlive the
   chat, write it into the md file a future session will read for that kind
   of work, before ending the turn:
   - a project-wide rule → `START-HERE.md` "Rules" (and a dated line in
     `DECISIONS.md`);
   - a rule for one part → that part's `AGENTS.md` "Rules the user has set";
   - a way of doing one kind of work → that playbook or brief;
   - if no file fits, add a section to the closest one and link it from
     `START-HERE.md` "Where things are written down".
   Write the date and, where it helps, the user's own words. Then **say in
   your reply which file you updated.**
4. **A newer decision replaces the old one in place.** Edit the old line; do
   not leave both. In `DECISIONS.md`, mark the old entry
   `Replaced by <date>` instead of deleting it. Two rules that disagree are
   worse than none.
5. **Every task ends by updating the notes, in the same commit as the work.**
   Run the end-of-task check below before you say the task is done. A change
   and the note that explains it travel together.
6. **Log every live-system change the same day** in `SERVER-CHANGES.md`:
   date, what changed, why, the backup's name, how to undo it. Setting names
   only, never secret values.
7. **Write down every trap.** Anything that cost time (a wrong path, a flaky
   command, a tool quirk) goes under "Traps" in the part's `AGENTS.md`, with
   what to do instead.
8. **No secrets in notes.** Name where a secret lives (an env var, a file
   path), never its value. No passwords, tokens, keys or private emails.

## End-of-task check (run it before saying "done")

Go down this list. Each "yes" means a file to edit now, in this commit.

- [ ] Did I add, move or rename a feature, file or command? → the part's
      `AGENTS.md` ("Where things are", "Commands") and, if it's new, the map
      in `START-HERE.md`.
- [ ] Did the user decide or prefer anything? → rule 3, and name the file in
      my reply.
- [ ] Did I hit a trap or learn something that cost time? → "Traps".
- [ ] Did I change a server, DNS, a cloud setting, a store listing or
      anything live? → `SERVER-CHANGES.md`, today's date.
- [ ] Did I finish, start, or leave half-done anything on the to-do list? →
      `START-HERE.md` "Still to do" (add, update, or remove the line; say
      what's left and what it waits on).
- [ ] Did this session do real work? → one short dated entry at the top of
      `RUN-LOG.md`.
- [ ] Did a link in "Where things are written down" go stale? → fix it.
- [ ] Is the change committed with the notes in the same commit?

Then say in your reply which notes you updated.

## Keeping the notes useful

The notes only work if a new session can read them fast. They rot in a few
known ways; avoid them:

- **`START-HERE.md` is a map, not a diary.** Keep it short enough to read in
  one go. Dated run reports go in `RUN-LOG.md`, never at the top of
  `START-HERE.md`. Decisions go in "Rules" (current state) and `DECISIONS.md`
  (history), not as new sections stacked at the top.
- **"Still to do" holds open items only.** When an item is done, remove it
  (the run log keeps the history). Each line says: what, its state, what it
  waits on, and where the details are.
- **One fact, one home.** Write a fact once, in the file a reader would look
  in, and link to it from elsewhere. Copies drift apart.
- **Current state over history.** Write what is true now. History belongs in
  `RUN-LOG.md`, `DECISIONS.md`, `SERVER-CHANGES.md` and git.
- **Plain short English.** Short sentences, the words the user uses, real
  file paths and commands in backticks. A reader should act on a line
  without asking.
- **When a file passes ~500 lines,** split the oldest part out
  (`RUN-LOG-2026.md`, `docs/history.md`) and link it.

## Claude's own memory folder

Claude Code also keeps a per-user memory folder
(`~/.claude/projects/<project>/memory/`, a `MEMORY.md` index plus one file per
fact). It is useful, but it is on one machine and one account only. So:

- The repo notes are the source of truth. Save every decision to the repo
  first (rule 3).
- Use a memory file only as a short pointer: the fact in one line, **Why**,
  **How to apply**, and which repo file holds the full rule. A template is in
  `templates/memory-fact.md`.
- Never put anything in memory that the repo should have.

## Setting it up in a project

1. Run `bash <this skill>/scripts/scaffold.sh <project-folder>` (add
   `--part <name>` for each part that needs its own `AGENTS.md`).
   On Windows PowerShell: `<this skill>\scripts\scaffold.ps1 -Project <folder> -Part <name>`.
2. Fill the `TODO` lines in `START-HERE.md` and each `AGENTS.md` from what
   you can see in the repo; ask the user only for what you can't find.
3. If the project already had a `CLAUDE.md`, the scaffold appended the rules
   block to it; check it reads well.
4. Commit the notes on their own: "Add continuity notes".
