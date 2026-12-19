---
name: ui-design
description: Staged UI/UX design playbook. Use whenever a session designs, builds, restyles or reviews any user interface - screens, pages, components, forms, landing or marketing pages, dashboards, admin or internal tools, PWAs, mobile layouts - including a single component or a small visual tweak, and when checking or critiquing how an existing UI looks or works.
---

# UI design playbook

Good UI is a few decisions made on purpose and then never broken. This playbook makes those
decisions in stages, each stage leaving a file in the project, so any later session (or an
unattended build) designs the same product instead of falling back to generic defaults.

Scope: web apps and PWAs, mobile-first screens, marketing/landing pages, admin/internal tools.

## Three layers: every rule sits in exactly one

| Layer | What it is | How to treat it | Where |
| --- | --- | --- | --- |
| **Fixed rules** | Geometry, consistency and accessibility laws that hold in every app | A gate. Never changed per project. A failure blocks "done". | `reference/fixed-rules.md` |
| **Defaults** | Conventions, default scales, and the ten conflict rulings | Use as given. A project may change one **once**, by recording it in `01_brief.md` and the token file, then applies it everywhere. | `reference/defaults.md` |
| **Purpose choices** | Fonts, type sizes and pairing, palette, density, tone, visual style | No global answer. Decided explicitly in the brief: exact fonts, exact colour values, a reference, and what the product must **not** resemble. | `stages/01_brief.md` |

Two fixed rules to keep in your head at all times (the full list is in the reference file):

- **Nested radius:** inner radius = max(0, outer radius − the padding/gap between them). An inner
  radius is never larger than its container's.
- **Equal gaps:** all gaps between sibling items in one group are identical, and the space
  between groups is larger than the space within a group.

Each rule carries a grade: Evidence, Standard, Geometry, Convention, Opinion or Synthesis.
Fixed rules are only Evidence, Standard or Geometry. Opinion never becomes a pass/fail check.

## Stages

All output lives in the **project**, in `docs/design/`. Read the stage's instruction file in this
skill (`stages/NN_*.md`) when you start that stage, not before.

| # | Stage | Instruction file | Output in the project | Stop for the user? |
| --- | --- | --- | --- | --- |
| 1 | Brief: user, tasks, purpose choices | `stages/01_brief.md` | `docs/design/01_brief.md` | **Yes** |
| 2 | Structure in words, before visuals | `stages/02_structure.md` | `docs/design/02_structure.md` | No |
| 3 | Direction: the closed token set | `stages/03_direction.md` | `docs/design/03_direction.md` + the project's token file | **Yes** |
| 4 | Screens: build, every state, tokens only | `stages/04_screens.md` | `docs/design/04_screens.md` + the code | No |
| 5 | Checks: measured, no judgement | `stages/05_checks.md` | `docs/design/05_checks.md` + the check script | No |
| 6 | Review: critique, fresh reviewer, owner | `stages/06_review.md` | `docs/design/06_review.md` | **Yes** |

`docs/design/STATUS.md` has one line per stage: `pending | in progress | done (+ date)`, plus the
next step. Update it whenever a stage changes, so a fresh session can orient in one read.

## Rules

1. Each stage reads only the previous stage's file, plus the token file and the reference files
   it names. Do not drag the chat in; if something matters, it goes in a stage file.
2. Stop at the end of stages 1, 3 and 6: show a short summary and wait for the user.
3. Stages 2, 4 and 5 run straight through. Stage 5 failures send you back to stage 4.
4. The token file is the single source of every visual value. Components never hold a raw
   colour, size, spacing or radius.
5. Design files are committed in the project like any other change (branch + PR, the usual
   git rules).

## Small changes

A single component, a restyle of one screen, or a tweak **skips to stages 4-6**, but:

- First read `docs/design/01_brief.md`, `03_direction.md` and the token file. Use what is there.
- If the project has **no** `docs/design/` yet: create a minimal `01_brief.md` (user, top task,
  purpose choices) and a minimal `03_direction.md` + token file from what the existing UI already
  does, then continue. Say in the files that they were reverse-written from the code.
- Run stage 5 on every screen the change touches. For a tweak, stage 6 may be the screenshot
  critique only (no fresh reviewer); say so in `06_review.md`.
- A change that needs a new token or changes a default is not small: go back to stage 3.

## Unattended (batch build, no user)

When there is no user to answer (a `feature-batches` session or any headless run):

- Never stop to ask. Do not wait at stages 1, 3 or 6.
- Decide from the brief first, then the defaults. Never invent a purpose choice silently: if the
  brief does not cover it, pick the option closest to the brief's reference and write it under
  **Assumptions** in that stage's file, marked `assumed`.
- If the project has no brief at all, write the minimal one, mark every answer `assumed`, and
  flag in `STATUS.md` that the owner has not approved it.
- Stage 6 still runs the fresh-context reviewer. The owner's own try-out stays `pending` in
  `STATUS.md`; say so in the PR text. It is never marked done by an agent.

## Honesty

- Never call a screen done, finished or checked unless the stage 5 checks ran on it and their
  output is recorded in `05_checks.md`. Otherwise say exactly where it stands: "built, not
  checked", "checked at 375 only", "3 fixed-rule failures open".
- A blank, loading or error screenshot where content was expected is a failure, not evidence.
- An agent's walkthrough is not a usability test. Every review report says so, and names what
  only a real person trying the top tasks can confirm.
- Never invent testimonials, logos, user counts, statistics or sample "proof". No real proof,
  no slot.

## Browser

Stages 5 and 6 use the VM's headless Chromium: write a `.cjs` script and run
`NODE_PATH=~/.local/lib/devvm-browser/node_modules node script.cjs`. Only against `localhost` or a
staging site opened through an approved `gk access` tunnel, never production. If the browser is
not installed, stop and say so (see `vm/browser/README.md` in the `devvm` repo); do not mark
checks as run.

## Reference files (read when a stage points to them)

- `reference/fixed-rules.md`: the gate. Every fixed rule, why, how to check it, grade and source.
- `reference/defaults.md`: every default with value, grade and source, and the ten rulings.
- `reference/ai-look.md`: the generic-look tells, why ban-lists fail, the lint thresholds.
