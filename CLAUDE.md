# KDDESIGN

A Claude Code plugin: seven design skills in `skills/` and the Nudge, a mod in `hooks/`.

## Checking a change

- `bash scripts/check.sh` runs every check that has to pass before a PR, in under a minute. CI runs it on every PR, and a cloud session's Stop hook runs it before the session may stop.
- `.claude/skills/verify/SKILL.md` says how to run the part that changed and look at it.

## What the code does not show

- `directory/` is generated from `skills/` (ADR 0049). After a change to crazy-prototype, whip-it, break-it or iterate-it, or to the version, run `node directory.mjs` and commit the result with it. An edit made in `directory/skills/` is lost at the next rebuild.
- Those four skills stay Markdown alone. The plugin directory takes scripts only from Verified organizations, so a script added to one of them takes it out of the listing.
- A decision that changes what a skill or the Nudge does gets an ADR in `docs/adr/`, numbered next, its title the decision as a sentence. Its new terms go into `CONTEXT.md`. Skills, pages and the README use the terms in `CONTEXT.md` and none of its _Avoid_ words, because users read the same words on the pages, in Deltas and in the Nudge.
- A change that reaches users is followed by its own commit, `kddesign <version>`, that raises `version` in `.claude-plugin/plugin.json` and rebuilds `directory/`: installed copies update only when the version changes.
- `skills/*/evals/private/` is ignored by git and holds real projects' data. Whoever edits a skill's Markdown leaves that skill's `private/holdout.json` unread, or the eval built on it stops measuring anything.
- A whip rule or a design-morph lesson is cut only with the maintainer, on the runs its `evals/README.md` describes under "Which rules still do work".
- `engine/`, `viewer/` and `review/` are shared by every run of their skill. A run writes data for them and leaves them as they are, so a change to one is a change to the plugin, with the sample in that skill's `evals/` covering it.
- The Nudge loads in a terminal session and the Desktop app's Code tab. In a cloud session, `claude -p` and the VS Code extension it does not draw, so there `claude plugin test .` is the only look at it.

## Writing a skill

The skills are written for current models (ADR 0052). Say what the run is for, the check that shows it is done, and why each rule holds, so the model can tell where the rule stops applying. Leave out capitals for emphasis, reminders to keep going, and steps the model would pick by itself. A rule whose miss cannot be taken back (a write that reaches a real backend, a fix over uncommitted work, a commit in the user's name) is held by something that does not depend on the model: break-it's layer and its proof, whip-it's snapshot, the Nudge's own code.
