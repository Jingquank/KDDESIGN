# The Nudge no longer parks under another mod's row

Status: narrows ADR 0012, whose parking under a survey stands.

ADR 0012 had the Nudge wait as one line in the status line whenever a survey or another mod held the band above the prompt, because every mod shared one drawing there and the Nudge's would have replaced the other's. Since Claude Code 2.1.323 each mod has a row of its own in the band: the next handler of the Nudge's `ui.render` hook always answers with the engine's own drawing, never another mod's, so the Nudge cannot see another mod's row and takes nothing from it by drawing.

So the Nudge parks only under a survey, and beside another mod it draws its own row. The branch that parked under another mod's drawing stays in `hooks/register.tsx` for releases before 2.1.323, where it still runs. Its test is removed: the test kit of a current release cannot put another mod's drawing beneath the Nudge, so the test failed there for a case that release no longer has.
