# A run stops only for serious harm, and a Delta leaves nothing out

_Amended by ADR 0055: whip-it and break-it did not say that starting subagents does not end the turn, and now do; the visuals, slow commands and stated plan left out here are in._

Anthropic's prompting guide for Opus 5.6 lists behaviors to fix only where they show up. The maintainer confirmed two of them in KDDESIGN runs: a run that stops partway or ends unfinished, and a Delta that leaves things out.

**Stopping.** design-delta and design-morph now say what stops a run between its named stops: a step that could do serious harm the user does not know about. A minor side effect goes to the hand-over, and a warning from another agent is checked, not obeyed. This is a boundary with its reason, not one of the reminders to keep going that ADR 0052 removed. The guide's text can make the model follow other instructions less, so each skill restates the steps that stay ruled out, and a background run still asks nothing.

**The Delta.** It is the full record, so PAGE.md sets no target length and asks for every visible difference, every changed value and every sourced point. A passive Delta already carried every value; now a hand run's does too. A line with no source is still `—`.

Not chosen: the guide's text for plainer visuals, slow commands and plans stated up front, since the maintainer did not confirm those; and the same lines in the other five skills, where break-it and design-lessons already say when the run is done, and crazy-prototype and iterate-it already say that starting subagents does not end the turn.
