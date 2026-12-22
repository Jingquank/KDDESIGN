# The skills answer the rest of the Opus 5.6 guide

ADR 0054 fixed the two behaviors of Anthropic's Opus 5.6 prompting guide that the maintainer had seen. An audit of all seven skills and the Nudge against the whole guide then found six more places, and the maintainer asked for all of them.

- **Waiting for subagents.** whip-it and break-it start checkers and runners in the background and never said the turn goes on until they answer. Now they do, as crazy-prototype and iterate-it did.
- **Stops.** design-delta's and design-morph's lists of where the run stops left out questions their own steps ask. The lists now match the steps, so no question reads as forbidden.
- **Transcripts.** design-delta reads only the conversation text of a transcript, with the user's answers to questions. In the one transcript measured, that text was 8% of 1.7 MB. The set of transcripts read stays the same, so no source is lost.
- **MP4.** Acts are rendered up to 4 at once, one page each, as the stills already were (ADR 0034).
- **Visuals.** Opus 5.6 keeps visual work simple unless asked, and crazy-prototype asked for no polishing on top. It now asks for better visuals within the one drawing pass. This amends ADR 0038; the floor stands, and so does the absence of a review pass. The guide's cost for this is about 15 to 40 percent more output tokens.
- **Plan first.** whip-it says its scope in a sentence or two before the first edit, and does not wait for an answer.

The Nudge's side judgement also gets 2000 tokens where it had 400: its model may think before it answers, thinking counts toward the limit, and a cut-off answer is not JSON.

Not chosen: the guide's text on research, word limits, calculations and lists word for word, since no skill has a matching gap.
