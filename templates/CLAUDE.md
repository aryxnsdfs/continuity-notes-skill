<!-- continuity-notes: start -->
# Notes rules (continuity notes)

**Read `START-HERE.md` first.** It is the map of everything: what this project
is, its parts and where each runs, how every change goes, the rules, and
what's still to do. Then read the `AGENTS.md` of the part you are working on.

**Work in the git clone** on branch `{{BRANCH}}`. Pull at the start, push at
the end (only when the user says so). Never work in a zip or a copied folder.

**Save what the user decides in chat, the same turn.** When the user gives a
preference, a rule, a correction, a method or a decision that should outlive
the chat, write it into the md file a future session will read for that kind
of work (`START-HERE.md` "Rules", the part's `AGENTS.md`, a playbook) and add a
dated line to `DECISIONS.md`, before ending the turn. Say in your reply which
file you updated. A newer decision replaces the old line; never keep both.

**Every task ends by updating the notes, in the same commit.** If you added a
feature, moved a file, changed a command, found a trap, changed a live system,
or finished or started something on the to-do list, update the files that
describe it: `START-HERE.md` (map, rules, "Still to do"), the part's
`AGENTS.md`, `SERVER-CHANGES.md` for live-system changes, and a short entry in
`RUN-LOG.md`. A new session knows only what these files say.

**No secrets in any note.** Name where a secret lives, never its value.
<!-- continuity-notes: end -->
