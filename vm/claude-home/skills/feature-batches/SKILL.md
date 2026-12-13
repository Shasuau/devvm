---
name: feature-batches
description: Build many features unattended, 4 per batch, each batch in its own fresh headless Claude session that plans, codes, reviews (score 90+), opens PRs and fixes CI until merged, while this session coordinates and sends the user a short update after each batch. Use when the user asks to build a phase, a list of features or a whole app "in batches", "unattended", or with the build pipeline.
---

# Building in batches (build pipeline)

You are the **main session**: you coordinate and report; you don't write the feature code. Each batch
runs in a fresh headless `claude -p` session started by `.pipeline/run-batches.sh`. It works through up
to 4 features fully (spec, code, review with a pass bar of 90, a PR per feature, CI fixes until merged)
and then exits. The pieces are installed on the VM:

- agents `architect`, `planner`, `coder`, `scorer`, `reviewer` (`~/.claude/agents/`)
- commands `/build` and `/continue-build` (interactive, local commits only)
- the template `~/.claude/pipeline-template/` (`run-batches.sh`, `land.sh`, `batch-prompt.md`,
  `install.sh`)

## 1. Set up (once per build)

1. **A worktree only for the build.** The batch sessions run `git add -A` there, so nothing else may
   ever work in it:
   `git -C ~/code/<project> fetch -q origin && git -C ~/code/<project> worktree add --detach ~/code/<project>/.claude/worktrees/build origin/dev`
   (if it exists already, reuse it). Make the main checkout ignore it: add `.claude/worktrees/` to
   `$(git -C ~/code/<project> rev-parse --path-format=absolute --git-common-dir)/info/exclude` if it isn't there.
   All steps below run in the build worktree.
2. Run `~/.claude/pipeline-template/install.sh`. It copies the files into `.pipeline/` and makes git ignore it.
3. **Adapt `.pipeline/batch-prompt.md`**, only its "Project commands" section: the project's real
   targeted-test, typecheck, lint and format commands (from its CLAUDE.md or package scripts), and any
   project hard rules. Keep everything else.
4. **Plan.** Delegate to the `architect` agent with the request and the testing policy (`tests`,
   `notests` or `follow-repo`; ask the user if unclear). If `.pipeline/plan.md` has OPEN QUESTIONS, ask
   the user and re-run. Then write `.pipeline/build-state.md`: `TESTING POLICY: ...`, the feature list as
   `- <n>. <title> — PENDING` (an em dash; `land.sh` matches it), a "Large/risky" list, a short "Process"
   section, and any hard rules. Write `.pipeline/state.md` as `feature: 1` / `iteration: 1`.
5. Show the user the feature list split into batches of 4 and get their OK to start. If a project has
   CI on paid GitHub-hosted runners, mention that every feature runs CI once as its own PR.

## 2. Each batch

1. Say you're starting batch N (features a to d). Start it in tmux, one batch at a time:
   `tmux new-session -d -s build-<project> -c <build worktree> '.pipeline/run-batches.sh 1'`
2. Wait for `.pipeline/runner-done` with a background command (Bash with `run_in_background`, e.g.
   `until [ -f .pipeline/runner-done ]; do sleep 60; done`, timeout 2 h; if it times out and tmux still
   has the session, start the wait again). Don't poll in the foreground and don't touch the worktree.
3. When it finishes, read `.pipeline/runner-done`, `.pipeline/batch-status`, the tail of
   `.pipeline/batch-log.md` and `.pipeline/waiting-on-user.md` (if any).
4. **Check before you report.** For each feature the log says landed, confirm with
   `gh pr view <pr> --json state,title,url` that it is really MERGED. Report what you found, not what the
   log claims.
5. **Send the user a short update:** features merged (title + PR link), anything not merged or
   blocked and why, anything waiting on them, and what's next.
6. Then:
   - `CONTINUE` → start the next batch (step 1). Don't wait for the user unless they asked you to.
   - `DONE` → final summary: every feature with its score and PR.
   - `STOP ...`, or `runner-done` with no status → explain plainly (quote the reason and the last
     lines of `.pipeline/batch-runner.log`) and wait for the user.

## Stopping and resuming

- To stop after the current batch: `touch .pipeline/STOP`. To stop now: `tmux kill-session -t build-<project>`
  (the next batch resumes from the state files).
- If the runner exited because of usage limits, it already waited and retried (30 min, up to 16 times).

## Rules

- Never edit files in the build worktree while a batch runs. A fix the user asks for meanwhile goes in
  your own worktree and branch, as a normal PR.
- Anything that needs the host (environments, deploys) is yours to do through `gk` after the features
  are merged, not the batch session's.
- Clean up when the build is done and the user agrees:
  `git -C ~/code/<project> worktree remove ~/code/<project>/.claude/worktrees/build`.
