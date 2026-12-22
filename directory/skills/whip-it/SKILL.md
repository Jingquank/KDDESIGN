---
name: whip-it
description: Whip a sloppy design back into line. Check the UI changes of this conversation (else of this branch) against fifteen fixed rules and fix every violation on the spot, then list what changed and which rule it broke.
disable-model-invocation: true
argument-hint: "[file | path | surface]"
---

# /whip-it

Hold the UI changes against the fifteen rules below and fix what breaks them, then and there. Do not ask first: the run keeps a snapshot, so every fix can be undone without touching the user's own work.

Before the first edit, say in a sentence or two which files are in scope and what you will hold them against, and go on without waiting for an answer: the user sees a wrong scope before the fixes land. Say so again, beside your next tool call, when the scope changes or checkers start.

## Scope

- **With an argument** (`$ARGUMENTS`): only the files, path or surface it names.
- **Without one**: the UI changes made in this conversation. With none, the current branch's UI changes since it left the default branch, uncommitted work included.

Artifact pages published in scope count too: fix them in the same file and redeploy to the same URL. On a `/crazy-prototype` page, fix only inside each Idea; never remove an Idea, and keep its number, its tick and the copy button.

Fix only the elements the changes added or changed. A violation in an older element on a surface the changes touched goes into the hand-over as a finding, unfixed.

Read code, and any screenshot of a surface in scope the conversation already holds; open no browser. Use the fifteen rules alone, never the project's design rules; rules 2, 12 and 14 compare against what the codebase already has (its controls, accent, icon set and type). An accessible name (`aria-label` and the like) is text like any other: it is not added unless asked for.

## Checkers

With 20 or more changed files in scope, split the reading across **checkers**: up to 4 read-only subagents of 5 to 10 files each, a surface's files kept together. Fixes stay with you, since two agents editing one file undo each other's work.

Start every checker in one message with the Agent tool. Its brief, word for word: its files and the hunks the changes made in them, the sections "Why models make slop" and "The rules", and the two paragraphs from "Fix only the elements". A checker edits nothing, may read any file to find what rules 2, 12 and 14 compare against, and answers per violation with file and line, the element, the rule number, what breaks it, whether the element is new or older, and the fix it would make. Checkers run in the background, so starting them does not end the turn: wait until every one has answered, or its files go unchecked. Check each answer against the code before you fix it. Rule 2 across batches is yours: two new controls in different batches that do the same job.

Fewer than 20 files, or no Agent tool: read them yourself.

## Snapshot

Fixes may land in files holding the user's uncommitted work, which a plain `git restore` would throw away. Before the first fix, run `git stash create`: it records the working tree without changing it and prints a hash (nothing on a clean tree; the snapshot is then `HEAD`). It skips untracked files, so copy each untracked file you will edit to `<scratchpad>/whip-it/` first.

## Why models make slop

Read every change as if a model made it, since one usually did. Three pulls make it sloppy:

1. **The average.** Unconstrained, a model's look converges on the generic Tailwind, Dribbble and tutorial pages of 2019 to 2024: purple gradients, rounded cards, Inter, three-column feature grids. Check every color, font, radius, shadow and grid nobody asked for (rules 12, 13).
2. **The look of effort.** Raters who rate fast reward what looks flashy and complete at a glance, so badges, flourish and eager copy beat quiet function. Check everything that is there to look finished (rules 1, 4, 5, 10, 11, 14, 15).
3. **Leaked context.** A model cannot tell the instructions it was given apart from what the user needs to read: told "Make this run client-side in the browser", it heads the page "100% Client-Side WebAssembly Processing". Read every string as the user (rule 6).

Every animation, gradient, border, blur, glow and badge must communicate a state change or guide attention to a high-priority action. "It looks like modern software" and "it looked too plain without it" are no reasons. A choice that only announces that its maker knew how to make it goes.

## The rules

1. Never add labels or explanation text that wasn’t explicitly asked for. Every extra line is something the user reads before they can act. Bad: "Type to search" under a search box; "Add a reference to something whose value you know, then type its value." under `[Add a reference]`. Good: the search box alone; `[Add a known value]` alone.

2. Be consistent in style, layout and general experience. If you’re designing a control, look for similar controls, and reuse their components/view code when you can. What the user learned on one control should already work on the next. Bad: a hand-rolled dropdown beside the app's own Select. Good: the app's own Select.

3. Keep things together that belong together. Users read nearness as belonging. Bad: a form's Save button at the bottom of the page, far below its fields. Good: Save right under the fields it saves.

4. Use animations only when they give the user needed context (e.g. things that would otherwise teleport in a confusing way). Bad: cards fading in on page load. Good: the rows below a deleted row sliding up, so they do not jump.

5. Use Occam’s Razor. Ask each UI element you want to add: Do you belong here? Will the user experience break down if I remove you? Is there a different more direct way to do what you do? Keep removing elements until removing one more would stop the user from doing something they need. Every element takes attention from the ones that matter. Bad: a Close button and a Cancel button that do the same thing. Good: one of them.

6. Never use jargon. Use words anyone can understand, about the user's task, never the build, the brief or the data: delete the build tool, the stack, the architecture, the client brief, the test setup and the database's field names, and say a server's state as the person's state. Bad: "Sync failed: 409 conflict"; "Built with Hugo. Written from Neovim."; "All files processed locally in your browser for privacy." on an internal utility; "Built with modern React hooks"; "One campus. One app." from the client brief; "Real services, no mocks."; "Your upload is in the queue."; `[Save 3 contacts as known people]` from a `relation: known` field. Good: "Someone else changed this. Reload to see it."; no such line; `[Save 3 contacts]`; the upload's row with its progress bar.

7. Avoid language as much as possible. Most of our worldwide audience are not native English speakers. Bad: "Click here to choose a file to upload". Good: a drop zone with an upload icon.

8. Show, don’t tell. Seeing a thing happen is understood faster than reading about it. Bad: "Your changes are saved automatically." Good: a tick that appears after each edit.

9. Align the text, not the box. When chips and rows have a tinted background, let the background hang outside the column so the text lines up with everything else. Check it in the code: the text's left edge (the container's left edge plus its left padding) equals the left edge of the column's other text, with the tint pulled outward by a negative margin of the same size. Bad: a tinted chip whose box sits on the column edge, so its label starts 8px in. Good: the tint hangs 8px outside the column and the label sits on the edge.

10. No eyebrows. No tiny uppercase, letter-spaced or monospace label above a heading, card or section, numbered or not, and no decorative `//`. Monospace and numbers are for genuine terminal output and serial numbers. Bad: `01 — FUNCTION, NOT FORM // ACTIVE | 37 UNITS`, `// SYSTEM STATUS: OPTIMAL`, `// 02 — CONFIGURATION MODULE` above "Project Settings". Good: "Project Settings" alone.

11. Badges only for exceptions. A badge or status pill marks an exceptional, dynamic or non-default state: `DISCONNECTED`, `ERROR`, `SYNCING (3 items left)`. A normal, perpetual state gets none. Bad: a pulsing green dot beside a static label; `ACTIVE` on the profile of the signed-in user; `VERIFIED` beside an internal system logo; `LIVE`, `SYNCED` or `SYSTEM READY` on a static page. Good: no badge, until the connection drops and `DISCONNECTED` appears.

12. No default look. Unless the product already looks that way, use its own type and colors: high-contrast neutrals and the one accent it has (with none, its ink color), flat where a gradient would go. Two defaults to undo. The purple one: an unprovoked indigo or violet primary (`#6366f1`, `#8b5cf6` and their kin), 135° diagonal gradients, blurry "aurora" blobs, glowing orbs, glassmorphism blur, animated gradient borders. The tasteful one that replaced it: a warm oatmeal, cream or off-white background (`#FBF9F5`), an editorial serif (Fraunces, Playfair, Cormorant) with JetBrains Mono, italic accent words in headlines, pill-shaped buttons, terracotta, clay or sage accents, `//` on tech headings. Bad: an Invite button in `linear-gradient(135deg, #6366f1, #8b5cf6)` on a page whose accent is blue; an enterprise inventory tracker that looks like a 19th-century apothecary catalogue. Good: the page's own blue, flat; the app's own sans and neutrals.

13. Give structure with space and type, not boxes. Separate content with spacing, divider rules or a step in type size and weight. No card inside a card, no "fingernail" (a notch or pill tab sticking out of a card's top edge), no grid of identical bordered cards. Bad: 12 `border border-slate-200 rounded-xl p-4 shadow-sm` cards on a `repeat(auto-fit, minmax(280px, 1fr))` grid; cards nested in cards. Good: one list with dividers, its groups set apart by headings and space.

14. No emoji in the interface: not in controls, headings, navigation or bullets. Where an icon adds clarity, take it from the product's one single-weight, monochrome set (such as Lucide, Phosphor or Heroicons). Bad: `🚀 Fast Performance`, `✨ Smart Workflows`, `💡 Pro Tip`. Good: "Fast Performance".

15. Plain words, no sales voice. Write literal, functional nouns and verbs. No stock verbs (Elevate, Supercharge, Unleash, Streamline, Empower, Unlock, Transform) or praise words (Seamless, Intuitive, cutting-edge, next-generation); no "It's not just X, it's Y"; no slogan or greeting on a working screen; no disabled button labelled with an instruction. Bad: "Supercharge your team's velocity with next-generation issue tracking."; "Welcome back, Alex! ✨ Ready to unleash today's potential?"; a login screen with "YOUR LANGUAGE SPACE — Thoughtful practice. Your pace. Your progress."; a disabled `[Select items to import]`. Good: "Assign bugs, track progress, and ship updates."; "Projects"; the sign-in form alone; a disabled `[Import]`.

## Hand-over

One list in the conversation, in the user's language: each fix as where, what changed, and the rule number it answers; then the findings left unfixed, with their rule numbers. End with the undo: `git restore --source <hash> -- <files>` (`git restore -- <files>` when the snapshot is `HEAD`), and the copies for untracked files. Then end the turn. Do not commit.
