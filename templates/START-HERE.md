# Start here: {{PROJECT}}

**Every AI assistant and every person reads this first**, before changing
anything. It is the map: what this project is, what runs where, how a change
goes live, the rules, and what's still to do. Each part's own `AGENTS.md`
goes deeper. You shouldn't need to read the whole codebase.

**Keep this file true.** When something here changes, edit it in the same
commit. Keep it a map: dated reports go in `RUN-LOG.md`, decision history in
`DECISIONS.md`, live-system changes in `SERVER-CHANGES.md`.

## What this is

TODO: two or three sentences. What it does, who uses it, where it lives
(repo URL, branch `{{BRANCH}}`, local folder).

## The parts

| Part | Folder | What it is | Runs where | Notes |
|---|---|---|---|---|
| TODO | `TODO/` | TODO | TODO (local, server, store, ...) | `TODO/AGENTS.md` |

## How every change goes (in this order)

1. **Change it here, in this repo**, and test it (each part's `AGENTS.md`
   says how).
2. **Commit and push** to `{{BRANCH}}` (only when the user says so).
3. **Deploy from what's in git**, never from a local folder or by hand.
   TODO: the deploy command for each part.
4. **Check it's live** (open the page, call the API, read the logs).
5. **If a live system changed** (settings, a secret, DNS, a container, a
   store listing), add a line to `SERVER-CHANGES.md` the same day.
6. **Update the notes** in the same commit: this file, the part's
   `AGENTS.md`, `RUN-LOG.md`. See "End-of-task check" below.

## Rules (the user's; don't break them)

Current rules only. When a rule changes, edit it here and add the history to
`DECISIONS.md`.

- TODO: rule. (the user, YYYY-MM-DD)

## Where things are written down

| Question | File |
|---|---|
| What has the user decided, and when? | `DECISIONS.md` |
| What did each session do? | `RUN-LOG.md` |
| What was changed on a live system, and how to undo it? | `SERVER-CHANGES.md` |
| TODO: how does part X work, its commands, its traps | `TODO/AGENTS.md` |

## Still to do

Open items only, newest first. Remove a line when it's done (the run log
keeps the history). Each line: what, its state, what it waits on, where the
details are.

- TODO

## End-of-task check

Before saying a task is done, update in the same commit:
- a feature, file or command added or moved → the part's `AGENTS.md` (and
  the map above if it's new);
- a decision by the user → "Rules" here or the part's `AGENTS.md`, plus
  `DECISIONS.md`; say which file in the reply;
- a trap → the part's "Traps";
- a live-system change → `SERVER-CHANGES.md`;
- the to-do list → "Still to do" above;
- the session's work → a short entry in `RUN-LOG.md`.
