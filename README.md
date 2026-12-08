<h1 align="center"><img src="docs/title.svg" alt="KDDESIGN" width="640"></h1>

<p align="center">Design skills for coding agents.</p>

KDDESIGN is a Claude Code plugin: seven design skills and the Nudge. Three of the skills form a loop that turns what you ship into design rules your agents follow. The other four work on one surface whenever you call them: raise a prototype toward the real product, fix sloppy UI by fixed rules, break a new screen the way the craziest real user would, or film a redesign.

<p align="center"><img src="docs/rule-loop.svg" alt="A marble run that follows one design change from Idea to rule. The seven skills are the red machines with dark labels: a marble leaves the crazy-prototype hopper, passes iterate-it, whip-it and break-it on the UI work run, drops through the git push trap door under the Nudge, and is recorded by design-delta. At five Deltas design-lessons tips out a design rule, which a lift carries back up. design-morph stands beside the run, filming an old page becoming a new one." width="100%"></p>

<sub>Follow the white marble: it is one design change. It leaves the hopper as a picked Idea, rolls the UI work run past the whip and the hammer, and waits on the trap door until you push. Under the Nudge it rolls through design-delta, which drops a Delta into the tube. The fifth Delta tips design-lessons, and a red marble, a rule, rides the lift back up to the build and to every later record. The dotted trace is a Fix Brief: what break-it knocked off the run goes back to the hopper.</sub>

## Install

In Claude Code, add this repo as a marketplace and install the plugin:

```
/plugin marketplace add Jingquank/KDDESIGN
/plugin install kddesign@kddesign
```

The skills run as `/kddesign:<name>` and the Nudge loads with them. To pick up a newer version, run `/plugin marketplace update kddesign`.

- **From a local clone:** `git clone https://github.com/Jingquank/KDDESIGN.git`, then `/plugin marketplace add ./KDDESIGN` and the same install line.
- **For one session:** `claude --plugin-dir .` in this folder loads it without installing.
- **Skills only, without the Nudge:** copy or symlink the folders in `skills/` into `~/.claude/skills/`. The commands are then `/<name>`, and nothing asks you when it is time to record. Don't combine this with the plugin, or every skill shows up twice.

## The skills

### The rule loop

| Skill | What it does |
|---|---|
| `/crazy-prototype <brief>` | Turns a brief into one Artifact page full of pickable Ideas. Tick the Ideas you mean, paste the Pick sheet back with what to do, and the next Round applies it. |
| `/design-delta` | Lays this conversation's or this branch's design Changes out on one Artifact page, the Design Changelog, Before beside After, each marked New or Fix. It writes a text Delta of the decisions into `docs/deltas/`, or the folder a `Design deltas:` line in `AGENTS.md` or `CLAUDE.md` names. Each still is taken once the page is at rest, and a reviewer who sees only the stills must find every Change in them. |
| `/design-lessons` | Reads every Delta, counts the sources behind each rule candidate, and puts those with enough evidence on one Artifact page, the Design Lessons Review. The rules you accept go into the project's design rules, which every coding agent reads through one line in `AGENTS.md`. It runs by itself once 5 Deltas have piled up since the last review. |

### On one surface

| Skill | What it does |
|---|---|
| `/iterate-it [lower] [link \| path] [Ideas]` | Moves one prototype's Fidelity in one direction and redeploys it to the same link. Raised, it uses the repo's own tokens, components, icons, fonts, copy and media, believable data, and every control's states. Told to lower it ("lower", "more abstract", "faux ui"), it turns content into bars and blocks with 3 to 7 real strings, keeping the look, the information architecture and every interaction. On a `/crazy-prototype` page it changes only the Ideas you name or Pick. |
| `/whip-it [scope]` | Checks this conversation's UI changes (else this branch's, or the scope you name), Artifact pages included, against fifteen fixed rules and fixes every violation on the spot. Nine hold any design: no labels nobody asked for, consistency and reuse, keep together what belongs together, animate only for context, keep removing, no jargon or leaked build details, as few words as possible, show don't tell, align the text, not the box. Six catch the defaults model-made UI falls back on: eyebrows, badges for states that never change, the purple glow and the cream-and-serif look, cards in cards, emoji, sales copy. It keeps a snapshot, so every fix can be undone, and lists what changed by rule. |
| `/break-it [scope]` | Opens the surfaces you just built in the running app and plays the craziest real person of the product against them: endless titles, 100 uploads, another language, double clicks, a dead network. Every write is held in the browser with a fake reply, so nothing reaches the backend. What broke lands on one Artifact page, the Break Report, each Break with a still, its steps and a Must. Tick the ones to fix and paste the Fix Brief into `/crazy-prototype`. |
| `/design-morph [act] [link] [--mp4]` | Turns a redesign into a film on one Artifact page: each Act morphs an old page into the new one element by element, grid and layout first, then content, then skin, with guide lines and a caption per Chapter. Sources are live URLs or two commits of one repo. It hands over only once its checker finds no overlap, clip, leftover or jump in any frame and a reviewer who sees only the frames returns nothing. Name an Act to redo it at the same link, or ask for the MP4. |

Every skill runs only when you call it. The Nudge offers the two that record.

## What you do

You answer the Nudge with one key, and you act in two places, each by pasting one text back into the conversation. Nobody reviews a Design Changelog: if a Kind or a Change on it is wrong, say so.

1. **On a prototype page.** Tick the Ideas you mean, copy the Pick sheet, and paste it back with what to do (drop, merge, vary). Pick sheets stay in prototyping and never become rules.
2. **On a Design Lessons Review.** Give each item Accept, Reject or Watch, add a Note to reword it, press Copy Verdicts and paste it back. Only then do the rules change. A preference you stated yourself is enough to put a candidate up; anything else needs two sources. The rules stay yours: edit them by hand, or ask any agent to.

## The Nudge

When you push UI work that no Delta has recorded yet, the Nudge asks once, above the prompt:

```
┌ feat/checkout 1f0d1e5‥9c2e4b1                                    █ █  ▄▀ █▀▀ ┐
  H O L D   Record what was pushed?                                ▀▀█ ▄▀  ▄▄█
  ███─███─███─██ Coupon Fix ██───────┼───────┼───────┼▲ now          to REVIEW
           Just pushed: 3 checkout changes ╰──────────────────────╯
  /checkout B● A●  /pricing B● A○                                       ◆ claim
└ 1: Do it   2: Why   3: Not now                                               ┘
```

The strip is your branch: solid blocks are the Deltas recorded since the last Design Lessons Review, ticks are the commits you just pushed, and `▲ now` is where you are. Around it: the branch and range, the count toward the next review (4 of 5), the pages it holds a Before and an After of, and the state word (`ARMED`, `REC`, `SAVED`, `HOLD` when it needs a key, `FAIL`). It fits the terminal's width and speaks the language you write in.

- **1** puts a one-line request into the conversation in your name and starts the run in a background subagent, so the conversation carries on. While it records, a red block grows over the commits; when it ends, the Nudge commits the Delta file and one row says `SAVED` with the page's link.
- **2** explains what the run would cover. **3** leaves it until the next push, which is then recorded with this one.
- At 5 Deltas it reads `HOLD` and offers the Design Lessons Review: **Open**, **Approve**, **Approve with Changes** or **Dismiss**. `/nudge` asks right away.

It stays off in a project until you have run `/design-delta` there by hand once, so projects without a UI are never asked, and it never asks about work you have not pushed. That first hand run also asks whether to record by itself from now on. Say yes, and the project's `Design deltas:` line gets `(auto)`: every push of UI work starts the same run without asking. Such a run opens no browser; it writes the Delta from the diff and your conversations and takes its pictures from snapshots of your pages that the Nudge saves under `.git/` while your dev server runs. Pushing approves what changed; nothing becomes a rule until you give Verdicts.

The Nudge is a Claude Code mod. It draws in the terminal and in the Desktop app's Code tab, not in the VS Code extension, `claude -p` or cloud sessions.

## What it runs, writes and sends

KDDESIGN has no server of its own and collects no telemetry. Everything below runs on your machine or through tools Claude already has.

- **Artifact pages.** The skills publish their pages (prototypes, Design Changelogs, Lessons Reviews, Break Reports, films) as Artifacts in your own claude.ai account. They are private until you share them. The pages load fonts from Google Fonts.
- **Files in your project.** `/design-delta` writes Delta files into `docs/deltas/` (or the folder your `Design deltas:` line names). `/design-lessons` edits your design rules only after you accept them. `/whip-it` and `/iterate-it` edit the UI code they are run on.
- **Browsers.** `/design-delta`, `/break-it`, `/design-morph` and `/iterate-it` open your pages with the browser tool Claude is using. `/break-it` answers every write with a fake reply in the browser, so nothing it does reaches a backend.
- **Local scripts.** The skills run their own Python and Node scripts from this plugin folder to build pages, take stills and check frames. `/design-morph --mp4` runs `ffmpeg` if you have it. Its sound uses a bundled copy of [cuelume](https://github.com/danielwh2/cuelume) 0.2.8 (MIT).
- **The Nudge.** It reads `git` state in the project you are in, and it stays off there until you have run `/design-delta` by hand once. After a push, it sends the last 10 messages of the conversation, each cut to 700 characters, to a Claude model through Claude Code, to judge whether the push changed something a user can see. While your dev server runs, it saves snapshots of your local pages (only `localhost` addresses) under `.git/kddesign/`. To take them, `skills/design-delta/viewer/snap.mjs` starts its own headless Chrome, Chromium or Edge with an empty profile and never uses your browser profile. When you press **1**, or when the project is set to `(auto)`, it puts a one-line request into the conversation in your name and starts `/design-delta` or `/design-lessons` in a background subagent. When that run ends, it commits only the Delta file it wrote, and pushes it on any branch but the default one. It may open a finished page's link in your default browser.

## One rule, all the way round

1. While building a checkout, you say “the pay button gets lost next to the coupon field”. `/design-delta` writes it into that Delta's Avoid, sourced to the conversation, and proposes `rule/primary-action-own-row`, Pending.
2. Weeks later, an onboarding commit says “Continue and Skip side by side; people pressed Skip by mistake”. Another Delta proposes the same id: now there are two sources.
3. That run writes the fifth Delta since the last review, so `/design-delta` runs `/design-lessons` at its hand-over. You get the Design Changelog and a Design Lessons Review together.
4. It counts sources as events, not lines: one conversation and one commit make 2, over the bar. The review shows the drafted rule, its sources, and the Before and After screenshots of the Change it came from.
5. You Accept with the Note “only in multi-step flows” and paste the Verdicts back. The rule is narrowed as the Note says and written into the design rules, which every coding agent reads through one line in `AGENTS.md`.
6. From then on `/design-delta` checks every Change against it. A Change that breaks it gets a `Breaks:` line; two breaks bring the rule back to a Design Lessons Review, where Accept keeps it and Reject removes it.

Vocabulary: [`CONTEXT.md`](CONTEXT.md).
