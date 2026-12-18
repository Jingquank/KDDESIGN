---
name: verify
description: Check a change to KDDESIGN by really running the part that changed (a skill on its eval fixture, a page built from its sample and opened in a browser, the Nudge's tests), from a fresh clone, without a screen and with made-up data only.
---

# Verify a change

`bash scripts/check.sh` has to pass first; it covers what a script can decide. This skill covers what has to be run and looked at. Go through the part that changed, try one thing that should fail, and show the output or a screenshot. Scratch files go in the scratchpad, never in the repo.

Needs: Node 22, Python 3 with Pillow 11.3 or later, the `claude` CLI, and `playwright` where `require` finds it (a cloud session has all four).

## A skill's Markdown changed

Run that skill on its fixture in a fresh context, so the run knows only what the files say, and score it as the skill's `evals/README.md` says.

| Skill | Run | Must match |
|---|---|---|
| design-lessons | `cp -R skills/design-lessons/evals/fixture <scratch>/fx`, then `claude --plugin-dir . -p "/kddesign:design-lessons --repo <scratch>/fx --plan" --allowedTools "Bash Read Write Edit Glob Grep"` | the six plan lines in its evals/README, line for line; `<scratch>/fx` unchanged |
| whip-it | `sh skills/whip-it/evals/setup.sh <case> <scratch>/whip-<case>`, then in that folder `claude --plugin-dir <repo> -p "/kddesign:whip-it" --allowedTools "Bash Read Write Edit Glob Grep"` | the case's row in its evals/README; run `clean` and the cases of every rule the change touched |
| break-it | `sh skills/break-it/evals/setup.sh`, as its evals/README says | its evals/README |
| design-morph | `/kddesign:design-morph --plan` on the pages its evals/README names | the plan table prints and the checker ran |
| design-delta | `/kddesign:design-delta --plan --repo <repo> --range <range>` on a repo with UI commits | the plan table; its scored fixtures are in `evals/private/`, which only the maintainer's machine has |

crazy-prototype and iterate-it have no fixture: run the skill on a small brief and open the page it publishes.

Something that should fail: for design-lessons, delete one `Rule candidate:` line from a Delta in the copy and see its id leave the plan.

## A page or an engine changed (`viewer/`, `review/`, `engine/`, `tools/`)

Build the sample, then open it without a screen. `shot.mjs` serves a folder, takes a full-page screenshot and exits 1 on a page error, a console error or a failed request. Read the screenshot.

```sh
# design-delta's viewer
cp -R skills/design-delta/evals/viewer-sample <scratch>/delta && python3 skills/design-delta/viewer/build.py <scratch>/delta
node .claude/skills/verify/shot.mjs <scratch>/delta <scratch>/delta.png

# design-lessons' Review page
mkdir -p <scratch>/lr && cp skills/design-lessons/evals/review-sample.json <scratch>/lr/review.json && cp -R skills/design-lessons/evals/ex <scratch>/lr/ && python3 skills/design-lessons/review/build.py <scratch>/lr
node .claude/skills/verify/shot.mjs <scratch>/lr <scratch>/lr.png

# design-morph's player, on the sample scripts/check.sh just built
node .claude/skills/verify/shot.mjs skills/design-morph/evals/clean <scratch>/morph.png
```

Something that should fail: break one field of the sample's data in the scratch copy (`delta.json`, `review.json`) and see `validate.py` or `build.py` name it. For the engine, the samples in `skills/design-morph/evals/broken/` are that test, and `check.sh` runs them.

The checks a screenshot cannot make (the slider, the width and theme switches, Copy Verdicts, the film's transport and sound) are listed in each skill's `evals/README.md`; drive them in the session's browser when the change touches them.

## The Nudge changed (`hooks/`)

`claude plugin test .` runs `tests/`, with no session and no sign-in. A new behaviour gets a test there named by what the user sees. The Nudge draws only in a terminal session or the Desktop app's Code tab, so a cloud session cannot look at it: say so in the hand-over and name what was left unseen.

## Slow or flaky

- A skill run with `claude -p` takes one to five minutes and its wording varies between runs; score what its evals/README scores, not the prose around it.
- `claude -p` in a cloud session may print that the hooks module is not loaded. Skills still run; the Nudge does not.
