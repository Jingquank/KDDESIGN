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

Read every change as if a model made it, since one usually did. Three pulls make a model's UI sloppy, and each says where to look:

1. **The average.** A model picks the most likely output. Without a constraint, its look drifts to the mean of the template and tutorial pages of 2019 to 2024: indigo and violet gradients, rounded cards, the Inter font, three-column feature grids. Look at every color, font, radius, shadow and grid nobody asked for. Rules 13, 14 and 17.
2. **The look of effort.** Raters skim, and reward output that looks finished at a glance, so flourish, badges and eager copy beat quiet function. Look at everything that is there to look finished: parallax, glowing orbs, frosted glass, eyebrows, status dots, emoji. Rules 1, 4, 5, 10, 12, 15 and 16.
3. **Leaked context.** A model cannot tell the instructions it was given apart from what the user needs to read, so the brief, the stack and the data model turn up as copy. Asked to run in the browser, it heads the page "100% Client-Side WebAssembly Processing". Read every string as the user would. Rules 6 and 11.

Every element, every flourish included, must be motivated, as a camera move in a film is: it tells the user what the tool is, where they are, or what to do next; it shows a state; or it makes the next step easier. A choice that exists only to show that its maker knew how to make it goes.

## The rules

Rules 1 to 9 are KD's. Rules 10 to 17 are drawn from birep's "LLM UI Smells & How to Avoid Them" (https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb), one rule per smell.

1. Never add labels or explanation text that wasn’t explicitly asked for. Every extra line is something the user reads before they can act. Bad: "Type to search" under a search box. Good: the search box alone.

2. Be consistent in style, layout and general experience. If you’re designing a control, look for similar controls, and reuse their components/view code when you can. What the user learned on one control should already work on the next. Bad: a hand-rolled dropdown beside the app's own Select. Good: the app's own Select.

3. Keep things together that belong together. Users read nearness as belonging. Bad: a form's Save button at the bottom of the page, far below its fields. Good: Save right under the fields it saves.

4. Use animations only when they give the user needed context (e.g. things that would otherwise teleport in a confusing way). Bad: cards fading in on page load. Good: the rows below a deleted row sliding up, so they do not jump.

5. Use Occam’s Razor. Ask each UI element you want to add: Do you belong here? Will the user experience break down if I remove you? Is there a different more direct way to do what you do? Keep removing elements until removing one more would stop the user from doing something they need. Every element takes attention from the ones that matter. Bad: a Close button and a Cancel button that do the same thing. Good: one of them.

6. Never use jargon. Use words anyone can understand. Bad: "Sync failed: 409 conflict". Good: "Someone else changed this. Reload to see it."

7. Avoid language as much as possible. Most of our worldwide audience are not native English speakers. Bad: "Click here to choose a file to upload". Good: a drop zone with an upload icon.

8. Show, don’t tell. Seeing a thing happen is understood faster than reading about it. Bad: "Your changes are saved automatically." Good: a tick that appears after each edit.

9. Align the text, not the box. When chips and rows have a tinted background, let the background hang outside the column so the text lines up with everything else. Check it in the code: the text's left edge (the container's left edge plus its left padding) equals the left edge of the column's other text, with the tint pulled outward by a negative margin of the same size. Bad: a tinted chip whose box sits on the column edge, so its label starts 8px in. Good: the tint hangs 8px outside the column and the label sits on the edge.

10. No eyebrows. No small uppercase, letter-spaced or monospace label above a heading, a card or a section, numbered or not, and no decorative `//`. Monospace and numbers belong to real terminal output, codes and serial numbers. An eyebrow dresses a plain container up as technical and says nothing the heading does not. Bad: "01 // CONFIGURATION MODULE · ACTIVE" above "Project settings". Good: "Project settings" alone.

11. Write about the user's task, never the build, the brief or the data. Read every string from the person's side: the stack, the architecture, the client's brief, the test setup and the database's field names are the maker's business, and a server's state is said as the person's state. A model copies what it was told into what it shows. Bad: "Built with Hugo. Written from Neovim." in a footer; "All files processed locally in your browser" on an internal tool; "One campus. One app." lifted from the brief; "Real services, no mocks"; "Save 3 contacts as known people" named after a `relation: known` field; "Not processed yet" on an upload. Good: the footer without the line; "Save 3 contacts"; the upload's row with its progress bar.

12. Badges only for exceptions. A badge or status pill marks a state that is unusual, urgent or changing: Disconnected, Error, Syncing (3 left). A state that is always true while the page is open gets none. A badge pulses or moves only while real background work runs. SaaS landing pages full of faked dashboards fill the training data. Bad: an "Active" badge on the profile of the signed-in user; a pulsing green dot beside "Live" on a static page; "Verified" beside the company's own logo; "Synced" and "System ready" that never change. Good: no badge, until the connection drops and "Disconnected" appears.

13. No default palette and no glow. No indigo or violet primary that nobody chose (#6366f1, #8b5cf6 and their kin), no 135° diagonal gradient, no blurred aurora blob or glowing orb behind the content, no frosted-glass blur, no animated gradient border. Use the colors the product already has: neutrals with strong contrast and its one accent, flat where a gradient would go. With no accent in the codebase, use its ink color. This is the most common scheme in template libraries, so it marks a page as made by default. Bad: an Invite button in `linear-gradient(135deg, #6366f1, #8b5cf6)` on a page whose accent is blue. Good: the page's own blue, flat.

14. Give structure with space and type, not boxes. Group content with whitespace, a divider, or a step in type size and weight. No card inside a card, no tab or notch sticking out of a card's top edge, no grid of identical bordered cards for content of unequal weight. The main work gets most of the room; secondary details stay compact. Models handle whitespace and hierarchy poorly, so they put a border around everything. Bad: twelve `border rounded-xl p-4 shadow-sm` cards in a `repeat(auto-fit, minmax(280px, 1fr))` grid; a settings card inside a page card. Good: one list with dividers, its groups set apart by headings and space.

15. No emoji in the interface. No emoji in headings, navigation, buttons, labels or list bullets. Where an icon helps, take it from the one icon set the product already uses, in one weight and one color, and only where it says something at a glance. An emoji is an icon that needs no dependency, so models reach for it. Bad: "🚀 Fast performance", "✨ Smart workflows", "💡 Pro tip". Good: "Fast performance", or the product's own icon where one says more than the words.

16. Plain words, no sales voice. Say what the screen does in plain nouns and verbs. No stock verbs (elevate, supercharge, unleash, streamline, empower, unlock, transform) and no praise words (seamless, intuitive, cutting-edge, next-generation, powerful); no "It's not just X, it's Y"; no slogan or greeting on a working screen; no sentence that repeats its button; no disabled button whose label is an instruction. Raters reward enthusiasm, and a model that does not know what a screen is for fills the gap with vague optimism. Bad: "Supercharge your team's velocity with next-generation issue tracking."; "Welcome back, Alex! ✨ Ready to unleash today's potential?"; a sign-in page that opens with "Your language space. Thoughtful practice. Your pace. Your progress."; "Add a reference" over "Add a reference to something whose value you know, then type its value."; a disabled button reading "Select items to import". Good: "Assign bugs, track progress, ship updates."; "Projects"; the sign-in form alone; "Add a known value" alone; a disabled "Import" that turns on once items are selected.

17. No tasteful costume either. The reaction against the purple look has become an average of its own: a warm cream page (#FBF9F5 and its kin), an editorial serif (Fraunces, Playfair, Cormorant) beside a monospace such as JetBrains Mono, terracotta, clay or sage accents, `//` before headings. Unless the product already looks that way, match the look to the product and its medium with the type and colors it already has. Bad: a warehouse inventory tracker in Fraunces on cream with a terracotta button, like an old apothecary's catalogue. Good: the app's own sans and neutrals.

## Hand-over

One list in the conversation, in the user's language: each fix as where, what changed, and the rule number it answers; then the findings left unfixed, with their rule numbers. End with the undo: `git restore --source <hash> -- <files>` (`git restore -- <files>` when the snapshot is `HEAD`), and the copies for untracked files. Then end the turn. Do not commit.
