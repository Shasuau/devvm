---
name: new-project
description: Plan a brand-new project in stages (idea, spec, plan) before writing code, keeping each stage in its own file. Use when the user wants to start a new app or project, or asks to plan or spec one.
---

# Starting a new project in stages

Plan before building, one stage at a time, with each stage's result in a file so any later
session (on any device) can pick up where the last one stopped. Inspired by staged workflows
(ICM) and Anthropic's spec-then-build practice; keep it light, not bureaucratic.

All stage files live in the project: `docs/plan/`.

```
docs/plan/
  01_idea.md    what and why, who it's for, what "done" looks like, what's out of scope
  02_spec.md    behaviour, screens/endpoints, data, constraints, open questions
  03_plan.md    ordered, PR-sized steps, each with how it will be checked
  STATUS.md     one line per stage: pending | in progress | done (+ date), and the next step
```

## Stages

1. **Idea** — Interview the user briefly (one question at a time, at most ~5). Write
   `01_idea.md`. Show a short summary and ask "is this right?" before moving on.
2. **Spec** — From `01_idea.md` only, write `02_spec.md`. List open questions at the end and get
   answers from the user. Don't invent requirements.
3. **Plan** — From `02_spec.md`, write `03_plan.md`: small steps, each one PR, each with its check
   (a test, a command, or what to look at). Ask the user to approve the plan.
4. **Build** — One step of `03_plan.md` per PR, following the git rules. Update `STATUS.md` after
   each merged step.

## Rules

- Each stage reads only the previous stage's file plus what it needs; don't drag the whole chat in.
- Update `STATUS.md` whenever a stage changes, so a fresh session can orient from it in one read.
- Stop at the end of each stage and wait for the user. Never run ahead into building.
- The plan files are committed in the project like any other change (branch + PR).
