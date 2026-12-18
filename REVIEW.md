# Review instructions

Failure in this repo means a skill or the Nudge changes something in a user's project that they did not ask for and cannot take back: a write that reaches a real backend during `/break-it`, a commit or push by the Nudge that holds more than the one Delta file, a `/whip-it` fix its snapshot cannot undo, a skill writing into the project outside the files the README names, or conversation text sent anywhere the README does not name. That is always Important.

- A claim about behavior needs a file and a line as evidence.
- If a bug is part of a pattern, say so, so every case gets fixed.
- When a `SKILL.md` changes, check that `README.md`, `CONTEXT.md` and that skill's `evals/README.md` still describe the same behavior, and that the change has an ADR when it changes what the skill does.
- When `hooks/` changes, check the code against what the README promises under "What it runs, writes and sends", and that the new behavior has a test in `tests/`.
- When `engine/`, `viewer/` or `review/` changes, check that a sample in that skill's `evals/` covers the change.
- In skill text, an instruction with no reason, capitals for emphasis, or a reminder to keep going is a finding: CLAUDE.md, Writing a skill.
- Skip `directory/` (generated), the `.avif` stills, and anything `scripts/check.sh` already checks.
- Style and naming are a Nit. Report five of those at most.
