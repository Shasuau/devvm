# The UI design playbook: owner's guide

This is for you, not for the agents. The agents' version is the `ui-design` skill in
`vm/claude-home/skills/ui-design/`.

## The point

Every Claude session on the VM now follows the same playbook when it designs or builds any
screen. It stops the two things that make agent-built UI look poor: small geometry mistakes
(uneven gaps, wrong corner radii) and the generic "AI-made" look.

The idea behind it: good UI is a few decisions made on purpose and then never broken. Bad UI
is what you get when those decisions are skipped and defaults fill the gap.

## Three layers

Every rule sits in exactly one layer.

### 1. Fixed rules: always true, never changed

Geometry, consistency and accessibility laws. They hold in every app. An agent may not call a
screen done while one of them fails. Your two examples are in, as written:

- **Nested corners.** Inner radius = outer radius minus the padding between them (never below
  zero). An inner corner is never rounder than its container's.
- **Equal gaps.** All gaps between items in the same group are identical. The space between
  groups is larger than the space inside a group.

Others of the same kind:

- Every size, spacing, radius, font size and colour comes from the project's token file.
  (A token is a named value, such as `--space-2: 8px`, that the whole app shares.)
- Controls in the same row have the same height.
- Items in a column share one left edge.
- The same component looks the same everywhere.
- Icon size follows the text next to it.
- Text contrast at least 4.5:1 (3:1 for large text and for borders, icons and focus rings).
- Touch targets at least 44px, 48px by default.
- Input text at least 16px on phones (smaller makes iPhones zoom in).
- Zoom is never disabled.
- Navigation stays visible. No hamburger menu on desktop.
- Every data screen has its loading, empty, error, success, offline and partial states designed.
- A confirmation dialog only for things that cannot be undone. Everything else gets undo.
- Nothing invented: no fake testimonials, logos or numbers.

There are 28 in total, in `reference/fixed-rules.md`, each with why and how it is checked.

### 2. Defaults: sensible starting values you can change once

Conventions that the big design systems agree on, plus rulings where sources disagree. A
project can change a default **once**, at the start, by writing it in its brief and token
file. After that it applies everywhere in that project.

### 3. Purpose choices: decided per app, in the brief

Fonts, type sizes, colours, density, tone and style depend on what the app is for and who
uses it. The playbook gives no global answer. Instead the brief must name:

- the exact fonts (with fallbacks and a reason),
- the exact colour values,
- one or two references (a product or publication to take qualities from),
- what the app must **not** look like.

Why so specific: research shows that telling a model "don't use generic fonts" just moves it
to the next most common font. Naming the exact choice works; ban-lists alone do not.

Tools get a calm, compact type set. Marketing pages get a bolder, more expressive one.

## The stages, and when it stops for you

Everything is written to `docs/design/` in the project, so any session on any device can pick
it up.

| # | Stage | What you get | Stops for you? |
| --- | --- | --- | --- |
| 1 | Brief | Who it is for, top tasks, the purpose choices | **Yes: approve it** |
| 2 | Structure | Screens, navigation and states, in words only | No |
| 3 | Direction | The token file and a sample page | **Yes: approve the look** |
| 4 | Screens | The built screens, every state | No |
| 5 | Checks | Measured results from a headless browser | No |
| 6 | Review | Critique, a second reviewer, then you | **Yes: try the top tasks** |

Notes:

- **Small changes** (one component, a tweak) skip to stages 4-6, but still read the existing
  brief and tokens and still run the checks.
- **Unattended builds** (the batch pipeline) never stop to ask. They decide from the brief and
  the defaults and write down what they assumed. Your try-out stays marked "pending" until you
  do it.
- **Honesty:** an agent may not say a screen is done unless the stage 5 checks ran and the
  results are recorded.

## What stage 5 measures

A script opens the app at phone, tablet and desktop size (375, 768 and 1440 wide), plus dark
mode and doubled text size, and measures: console errors, sideways scrolling, target sizes,
contrast, values that are not tokens, nested-radius mistakes, uneven gaps, mismatched control
heights, layout jumps, missing states, and a "generic look" count.

The generic-look count checks for 18 known signs (one default font for everything, purple
brand colour, gradients everywhere, identical icon cards, emoji as icons, and so on). Four or
more on one screen raises a flag. A sign you chose on purpose in the brief does not count.

## Defaults you can override

Change any of these once per project, in the brief. Full list: `reference/defaults.md`.

| Default | Value |
| --- | --- |
| Spacing scale | 4, 8, 12, 16, 24, 32, 48, 64, 96 px |
| Body text | 16px (14px only in dense tables) |
| Type sizes, tools | 12, 14, 16, 20, 24, 32 |
| Type sizes, marketing | 16, 20, 24, 36, 48, 60 |
| Line length | 50-75 characters |
| Font weights | two or three |
| Radius steps | 3-5 from 2, 4, 6, 8, 12, 16, 24, 32 px |
| Shadows | 3-4 levels |
| Breakpoints | under 600, 600-839, 840-1199, 1200-1599, 1600 and up |
| Row / control height | 40px, compact 32px, touch 48px |
| Dark mode | follows the device setting |
| Phone navigation | labelled bottom bar, 3-5 items |

The ten rulings, where sources disagree:

| Question | Default ruling |
| --- | --- |
| When to validate a form field | When leaving the field, only for clear format rules; everything on submit; never while typing |
| Step list in a wizard | Show for short fixed flows; leave out when the flow branches |
| Toasts (brief pop-up messages) | May confirm; never the only record of something |
| Zebra stripes in tables | None in interactive tables; highlight on hover |
| Lighter secondary text | Fine if it still passes 4.5:1 |
| System fonts or brand fonts | Brand face for marketing and headings; system or one UI font for dense app text |
| Big type contrast | Yes on marketing pages; restrained in tools |
| Main action on phones | On the row or card itself; a sticky bottom button only if large |
| Button in the hero | A small ask first; the full ask after the proof |
| Breakpoints | One set per project, written down |

## What is weakly evidenced

Worth knowing before you trust a rule too far:

- **The floor is solid, the taste is not.** Contrast, target sizes, visible navigation and
  response times rest on standards or measured studies. Almost everything about "looking
  good" or "looking AI-made" is opinion; only one measured study exists.
- **The studies are old.** Hidden navigation: 2015-16. "Five users find 85% of problems":
  1990s. Reading behaviour: 1997. Phone grip: 2013-17. No newer repeats were found.
- **Nothing measures** whether a distinctive design does better than a template, whether token
  consistency improves usability, or how well a model judges a screenshot.
- **Numbers made by the researchers or this playbook** (marked "Synthesis"): the spacing
  scale, the 2:1 group spacing, the control heights, the icon-size rule, the ten rulings, the
  lint's detection cut-offs, and the checked screen sizes.
- **No sourced values at all** for animation durations. Each project chooses its own.
- **Disputed:** table row density (sources disagree on what "compact" means).
- **The 16px iPhone rule** comes from developers' experience, not Apple's documentation.
- **Agent review is not user testing.** Automated checks find perhaps 30-57% of accessibility
  problems. That is why the last step is always you, trying the top tasks.

## How to change the playbook

- **For one project:** change a default in that project's brief (stage 1) and it is recorded
  in stage 3. No change to the playbook is needed.
- **For all projects:** open a PR in the `devvm` repo against the files in
  `vm/claude-home/skills/ui-design/`. Fixed rules live in `reference/fixed-rules.md`, defaults
  in `reference/defaults.md`. Never edit `~/.claude/` directly; it is installed from the repo.
- Keep each rule in one layer, keep its grade and source, and add no number without a source
  (or mark it "Synthesis").
- A fixed rule should only be added if it is geometry, a formal standard, or measured evidence.

The research behind all of this is in `docs/design-playbook/report.md` (the summary report) and
`docs/design-playbook/research/` (the seven sourced notes it was built from).
