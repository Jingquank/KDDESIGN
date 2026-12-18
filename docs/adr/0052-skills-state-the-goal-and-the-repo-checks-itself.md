# Skills state the goal and its check, and the repo checks itself

Claude Code's guidance changed in December 2026 ("Rethinking Claude Code best practices"): current models take the goal and the reason and pick their own steps, reminders to keep going now push them off course, and what cannot be left to a model belongs in the harness or the environment (a deny rule, a hook, CI), with a fresh reviewer for the rest. The skills and the repo were audited against it.

**The skills.** Most of them already said why each rule holds and ended each step on a completion line, so little moved:

- design-morph's list of seven early stops, break-it's and design-lessons' "do not end the turn" paragraphs, were written for models that stopped early. Each is now one statement of when the run is done and why a run that ends sooner is broken. design-morph keeps its checklist, and says in one paragraph why the checker, the text check and the reviewer never stand in for one another.
- design-morph's "never edit `engine/`" keeps its rule and gains its reason: `Findings: 0` means something only from the unmodified checker.
- A session with one browser tool and no rule of the user's naming a browser uses that tool. break-it, design-delta and design-morph asked even then, with nothing to choose between, which stalls a session nobody watches.
- crazy-prototype's grill asked one question per call "by the user's standing rule", the maintainer's own rule in a published skill. It now gives the reason.

No whip rule and no design-morph lesson was cut: those go by the runs in their evals, with the maintainer. No skill gained a frontmatter hook: a skill's hook stays registered until the session ends, so one that refused commits during `/whip-it` would refuse the user's next commit too. And each rule whose miss cannot be taken back already has a holder that is not the model (break-it's layer and its proof, whip-it's snapshot, the Nudge's own code for its commit and push); the rest can be reverted, which is where the guidance leaves a rule to the model.

**The repo.** It had evals to run by hand and nothing that ran them. Now:

- `scripts/check.sh` runs what a script can decide in a few seconds: skill frontmatter, links between skill files, `directory/` against `skills/`, the viewer and Review samples, design-morph's engine samples, the manifest, the Nudge's tests.
- A Stop hook runs it in cloud sessions and sends the session back up to three times; CI runs it on every PR; CODEOWNERS names the files that decide what passes and the riskiest paths.
- `.claude/settings.json` denies what cannot be undone here (uncommitted work thrown away, a merge, an edit to the checks themselves) and reading `.env` files.
- `CLAUDE.md` holds only what the code does not show, `REVIEW.md` tells a fresh reviewer what failure means here, and the project's `verify` skill says how to run the part that changed.

Not chosen: a script in crazy-prototype or iterate-it to check the working floor (ADR 0049 keeps them Markdown alone, and ADR 0038 holds the floor while building), and running the model-scored evals in CI (minutes each, and they need a signed-in model).
