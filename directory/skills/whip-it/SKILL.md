---
name: whip-it
description: Whip a sloppy design back into line. Check the UI changes of this conversation (else of this branch) against seventeen fixed rules, KD's nine and eight against the smells of model-made UI, and fix every violation on the spot, then list what changed and which rule it broke.
disable-model-invocation: true
argument-hint: "[file | path | surface]"
---

# /whip-it

Hold the UI changes against the seventeen rules below and fix what breaks them, then and there. Do not ask first: the run keeps a snapshot, so every fix can be undone without touching the user's own work.

## Scope

- **With an argument** (`$ARGUMENTS`): only the files, path or surface it names.
- **Without one**: the UI changes made in this conversation. With none, the current branch's UI changes since it left the default branch, uncommitted work included.

Artifact pages published in scope count too: fix them in the same file and redeploy to the same URL. On a `/crazy-prototype` page, fix only inside each Idea; never remove an Idea, and keep its number, its tick and the copy button.

Fix only the elements the changes added or changed. A violation in an older element on a surface the changes touched goes into the hand-over as a finding, unfixed.

Read code only; open no browser. Use the seventeen rules alone: do not read the project's design rules. Rules 2, 13, 15 and 17 compare against what the codebase already has (its controls, its accent, its icon set, its type), so read its code for that. An accessible name (`aria-label` and the like) is text like any other: it is not added unless asked for.

## Checkers

With 20 or more changed files in scope, the reading is split across **checkers**, read-only subagents that each hold a few files against the rules at once (ADR 0035). Fixes stay with you, since two agents editing one file undo each other's work. Then:

1. Cut the files into batches of 5 to 10, at most 4 batches, keeping the files of one surface together.
2. Start every checker in one message with the Agent tool, each with only its brief: its files and the hunks the changes made in them, the section "Why models make slop" and the seventeen rules below, and the two paragraphs above from "Fix only the elements", all word for word. Its rules: edit nothing; read any other file of the codebase to find what rules 2, 13, 15 and 17 compare against; answer per violation with file and line, the element, the rule number, what breaks it, whether the element is new or older, and the fix it would make.
3. Check every violation they return against the code before you fix it. Rule 2 across batches is yours: two new controls in different batches that do the same job.

Fewer than 20 files, or no Agent tool: read them yourself.

## Snapshot

Fixes land in files that may hold the user's uncommitted work, where a plain `git restore` would throw that work away too. So before the first fix, run `git stash create` in the repo: it records the working tree without changing it and prints a hash (nothing when the tree is clean, and then the snapshot is `HEAD`). It does not cover untracked files: copy each untracked file you will edit to `<scratchpad>/whip-it/` first.

## Why models make slop

A film director's camera move with nothing to follow is the director showing off; a model's UI is full of the same unmotivated moves: parallax for the sake of parallax, glowing purple orbs, glassmorphism blur, metadata eyebrows. Read every change as if a model made it, since one usually did. Three pulls make a model's UI sloppy, and each says where to look:

1. **The average.** A model picks the most probable next token. Unconstrained, its visual choices converge on the mean of every generic Tailwind, Dribbble and tutorial page scraped between 2019 and 2024: purple gradients, rounded cards, the Inter font, three-column feature grids. Look at every color, font, radius, shadow and grid nobody asked for. Rules 13, 14 and 17.
2. **The look of effort.** Models are tuned on human feedback, and raters who rate fast reward output that looks high-effort, flashy and complete at a glance. Marketing fluff, decorative badges and whiz-bang styling score higher than quiet, functional restraint. Look at everything that is there to look finished. Rules 1, 4, 5, 10, 12, 15 and 16.
3. **Leaked context.** The agent thinks out loud on the canvas: given implementation details, instructions or goals, a model bleeds them into user-facing copy and decorative headers, since it cannot tell instructions given to it apart from what the user needs to read. Told "Make this run client-side in the browser", it plasters "100% Client-Side WebAssembly Processing" across the header. Read every string through the user's eyes. Rules 6 and 11.

Visual flourish and layout exist only to orient the user, communicate state and reduce friction. Ask of every animation, gradient, border, blur, glow and badge: does it communicate a state change, or guide attention to a high-priority action? An animated gradient border, a glowing backdrop blur, a pulsing green dot and a monospace eyebrow added because "it looks like modern software" fail; so does anything kept because "it looked too plain without it". An element that does not help the user understand what the tool does, where they are or what to do next is noise. If a design choice only exists to announce that its maker knew how to make it, delete it: the tool gets out of the way, and every pixel is motivated.

## The rules

Rules 1 to 9 are KD's. Rules 10 to 17 take in birep's "LLM UI Smells & How to Avoid Them" (https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb), one rule per smell.

1. Never add labels or explanation text that wasn’t explicitly asked for. Every extra line is something the user reads before they can act. Bad: "Type to search" under a search box. Good: the search box alone.

2. Be consistent in style, layout and general experience. If you’re designing a control, look for similar controls, and reuse their components/view code when you can. What the user learned on one control should already work on the next. Bad: a hand-rolled dropdown beside the app's own Select. Good: the app's own Select.

3. Keep things together that belong together. Users read nearness as belonging. Bad: a form's Save button at the bottom of the page, far below its fields. Good: Save right under the fields it saves.

4. Use animations only when they give the user needed context (e.g. things that would otherwise teleport in a confusing way). Bad: cards fading in on page load. Good: the rows below a deleted row sliding up, so they do not jump.

5. Use Occam’s Razor. Ask each UI element you want to add: Do you belong here? Will the user experience break down if I remove you? Is there a different more direct way to do what you do? Keep removing elements until removing one more would stop the user from doing something they need. Every element takes attention from the ones that matter. Bad: a Close button and a Cancel button that do the same thing. Good: one of them.

6. Never use jargon. Use words anyone can understand. Bad: "Sync failed: 409 conflict". Good: "Someone else changed this. Reload to see it."

7. Avoid language as much as possible. Most of our worldwide audience are not native English speakers. Bad: "Click here to choose a file to upload". Good: a drop zone with an upload icon.

8. Show, don’t tell. Seeing a thing happen is understood faster than reading about it. Bad: "Your changes are saved automatically." Good: a tick that appears after each edit.

9. Align the text, not the box. When chips and rows have a tinted background, let the background hang outside the column so the text lines up with everything else. Check it in the code: the text's left edge (the container's left edge plus its left padding) equals the left edge of the column's other text, with the tint pulled outward by a negative margin of the same size. Bad: a tinted chip whose box sits on the column edge, so its label starts 8px in. Good: the tint hangs 8px outside the column and the label sits on the edge.

10. No eyebrows. No tiny uppercase, letter-spaced or monospace label stamped above a heading, a card or a section, numbered or not, and no decorative `//`. Monospace tags and numbers are only for genuine terminal output or serial numbers. An eyebrow is decorative cargo-culting: it tries to make a generic container look technical, structured or futuristic, and says nothing the heading does not. Bad: `01 — FUNCTION, NOT FORM // ACTIVE | 37 UNITS`, `// SYSTEM STATUS: OPTIMAL`, `01 // OVERVIEW - ACTIVE` above an H2, `// 02 — CONFIGURATION MODULE` above "Project Settings". Good: "Project Settings" alone.

11. Write about the user's task, never the build, the brief or the data. The UI does not explain its backend, its architecture or its prompt to the person using it: audit every string through their eyes, and delete what they do not care about (the build tool, the stack, the architectural constraints, the client brief, the test setup, the database's field names). A server's state is said as the person's state. A model cannot separate the instructions given to it from what the user needs to read. Bad: "Built with Hugo. Written from Neovim."; "All files processed locally in your browser for privacy." on an internal utility; "Processed client-side in browser"; "Built with modern React hooks"; "One campus. One app.", leaked from the executive client brief; "Real services, no mocks." in code or test descriptions; "Your upload is in the queue." and "Not processed yet.", the server's state; `[Save 3 contacts as known people]`, a database field (`relation: known`) turned into a label. Good: the footer without the line; `[Save 3 contacts]`; the upload's row with its progress bar.

12. Badges only for exceptions. Badges and status pills are for exceptional, dynamic, critical or non-default states: `DISCONNECTED`, `ERROR`, `SYNCING (3 items left)`. A state that is normal and perpetual gets no badge. Never animate a badge unless it stands for a background process in flight. The training data is packed with SaaS landing pages showing simulated dashboards. Bad: pulsing neon green or blue radar dots beside labels with no reason to pulse; an `ACTIVE` badge on a student ID profile that is always active while logged in; a `VERIFIED` pill next to an internal system logo; `LIVE`, `SYNCED` or `SYSTEM READY` on a static page. Good: no badge, until the connection drops and `DISCONNECTED` appears.

13. No default palette and no glow. No unprovoked indigo or violet primary (`#6366f1`, `#8b5cf6` and their kin), no 135° diagonal gradient, no giant blurry gradient "aurora" blob or glowing orb behind the content, no glassmorphism blur, no animated gradient border. Ground the palette: high-contrast neutrals with one deliberate accent, the one the product already has (with none in the codebase, its ink color), and a flat solid color wherever a gradient would go. This is the single most over-represented color scheme in modern template libraries. Bad: an Invite button in `linear-gradient(135deg, #6366f1, #8b5cf6)` on a page whose accent is blue. Good: the page's own blue, flat.

14. Give structure with space and type, not boxes. Separate content with spacing, divider rules or a step in type size and weight. No card inside a card, no "fingernail" (a curved notch or colored pill tab sticking out of a card's top edge), no grid of identical bordered cards. Set priority: the primary workspace is large and may be asymmetric; secondary details are compact. Models struggle with whitespace and hierarchy, so instead of type scale or margins they wrap everything in a bordered container. Bad: 12 identical `border border-slate-200 rounded-xl p-4 shadow-sm` cards on a rigid `repeat(auto-fit, minmax(280px, 1fr))` grid; cards nested inside cards inside cards. Good: one list with dividers, its groups set apart by headings and space, the main work given most of the room.

15. No emoji in the interface. No emoji in UI controls, headings, navigation links or bullet points. If an action or a navigation item needs an icon, take it from one consistent, single-weight, monochrome set, the one the product already uses (Lucide, Phosphor and Heroicons are such sets), and only where the icon adds clarity, not just color. Models reach for emoji as a zero-dependency shorthand for icons. Bad: `🚀 Fast Performance`, `✨ Smart Workflows`, `💡 Pro Tip`, `🔥` on a button. Good: "Fast Performance", or the product's own icon where one says more than the words.

16. Plain words, no sales voice. Write literal, humble, human copy in direct, functional nouns and verbs: no screen reads like an insecure startup landing page. No stock verbs (Elevate, Supercharge, Unleash, Streamline, Empower, Unlock, Transform) and no praise words (Seamless, Intuitive, cutting-edge, next-generation); no empty formula such as "It's not just X, it's Y"; no tagline, slogan or greeting on a working screen; no hint beside a button that repeats the button; no disabled button labelled with an instruction. Annotators reward enthusiastic, polished-sounding prose, and a model that does not know what a screen does fills the void with vacuous corporate optimism. Bad: "Supercharge your team's velocity with next-generation issue tracking."; "Experience the power of task management with our cutting-edge intuitive interface."; "It's not just a dashboard — it's your command center."; "Welcome back, Alex! ✨ Ready to unleash today's potential?"; a login screen with seven slogans, "YOUR LANGUAGE SPACE — Thoughtful practice. Your pace. Your progress. Sign in to pick up where you left off."; `[Add a reference]` beside "Add a reference to something whose value you know, then type its value."; a disabled `[Select items to import]`. Good: "Assign bugs, track progress, and ship updates."; "Projects" or "Open Tasks"; the sign-in form alone; `[Add a known value]` and no sentence; a disabled `[Import]` that turns on once items are selected.

17. No tasteful costume either. Avoiding the purple, a model over-corrects to a predictable indie-hacker look, and that counter-trend to slop has itself become a statistical average: a warm oatmeal, cream or off-white paper background (`#FBF9F5`), a high-contrast editorial serif (Fraunces, Playfair, Cormorant) paired with JetBrains Mono, italic accent words in headlines, pill-shaped buttons, terracotta, clay or sage green accents, decorative `//` on tech headings. Match the design language to the actual medium and problem domain, with the type and colors the product already has; a product that already looks this way keeps its look. Bad: an enterprise inventory tracker that looks like a 19th-century apothecary catalogue, Fraunces on cream with a terracotta button. Good: the app's own sans and neutrals.

## Hand-over

One list in the conversation, in the user's language: each fix as where, what changed, and the rule number it answers; then the findings left unfixed, with their rule numbers. End with the undo: `git restore --source <hash> -- <files>` (`git restore -- <files>` when the snapshot is `HEAD`), and the copies for untracked files. Then end the turn. Do not commit.
