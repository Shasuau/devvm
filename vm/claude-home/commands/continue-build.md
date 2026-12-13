Resume an interrupted build in the current project.

Settings: threshold = 90, max iterations per feature = 4. The subagents do NOT know the threshold. You own it.

Git policy: same as /build. Commit locally after each passing feature. NEVER branch, push, merge, or remote — never add or modify a remote, leave any existing remote untouched. You may run git init, git add, git commit, git diff, and git status.

GIT GUARD (do this once, before the first commit of the run): run `git status`. If it reports this is not a git repository, run `git init` — local only, no remote. Make sure a .gitignore exists and excludes `.pipeline/`, `node_modules/`, and the build output directory; create or append it if needed.

PIPELINE FILE RULE: within a single feature's iterations you NEVER delete spec.md, changes.md, score.md, or review.md — each stage overwrites its own file and the planner reads the previous review.md and score.md to revise. The only reset is the per-feature ARCHIVE step below.

The arguments may begin with a mode keyword:
- "auto" -> run straight through, only stopping when a feature fails to clear the bar.
- "checkpoint" (default) -> pause for my sign-off after each feature before starting the next.
If no mode is given, default to checkpoint.

STAGE 1 - FIND WHERE WE LEFT OFF
Read .pipeline/build-state.md. If it does not exist, STOP and tell me there is no interrupted build in this directory — use /build to start one.

From build-state.md, identify:
- The testing policy recorded for this build (carry it forward; pass it to every subagent just as /build does). If it is not recorded, default to follow-repo.
- Features already marked DONE (skip these entirely).
- The first feature marked PENDING (this is where we resume).
- All remaining PENDING features after it.

Show me the recovery summary before doing anything:
- Which features are already DONE and their scores.
- Which feature we are resuming from.
- Which features are still ahead.
- The testing policy in effect.
Then wait for me to confirm before continuing.

STAGE 2 - CONTINUE FROM THE FIRST PENDING FEATURE
For each remaining PENDING feature, in order, run the exact same logic as /build STAGE 2:

  ARCHIVE & RESET: if .pipeline/review.md exists from a previous feature, move it together with the previous feature's spec.md, changes.md, and score.md into .pipeline/history/<feature-number>-<short-slug>/ . This clears the working files (planner sees a fresh request) while preserving the reviewer's notes. Do not touch plan.md or build-state.md.

  CASE A - the feature title starts with SCAFFOLD:
    This should already be DONE. If it is PENDING something went wrong very early. STOP and tell me the scaffold never completed — I should check the project state and run /build fresh.

  CASE B - any normal feature:
    Run the scored loop, tracking the iteration in .pipeline/state.md:
    1. Delegate to the planner subagent and the testing policy. On iteration 1 tell it FRESH request and pass this feature. On later iterations tell it explicitly "this is REVISION N, read .pipeline/review.md and address every IMPROVEMENT." Wait for .pipeline/spec.md. If it has OPEN QUESTIONS, stop the whole build and show them to me.
    2. Delegate to the coder subagent. Wait for .pipeline/changes.md.
    3. Delegate to the scorer subagent. Wait for .pipeline/score.md.
    4. Delegate to the reviewer subagent. Wait for .pipeline/review.md.
    5. Read CONFIRMED SCORE and VERDICT from .pipeline/review.md.
    6. If CONFIRMED SCORE >= 90 AND VERDICT is SHIP-CANDIDATE: the feature passed, leave the loop.
       Else if this was iteration 4: the feature hit STOPPED AT CAP, leave the loop.
       Else: increment the iteration and go back to step 1. (review.md and score.md stay in place so the planner can read them.)

  AFTER THE FEATURE RESOLVES:
    - If it hit STOPPED AT CAP: STOP THE WHOLE BUILD HERE. Leave the failed feature's changes uncommitted on top of the last good commit. Run git diff --stat, summarise the most recent change, quote the reviewer's CONFIRMED SCORE and IMPROVEMENTS, and tell me the branch I am on. Say plainly that this feature did not meet the bar and needs my review before the build can go on.
    - Otherwise the feature passed. Run the GIT GUARD if you have not yet this run, stage all changes and commit them on the current branch with the message "feat: <feature title>". Mark it DONE in .pipeline/build-state.md and record its final score and commit hash there. Do not push or merge.
    - Then, if the mode is checkpoint: pause, report this feature's final score and commit hash, run git diff so I can see what just landed, and wait for me to approve before starting the next feature.
    - If the mode is auto: continue straight to the next feature.

STAGE 3 - DONE
When every feature is DONE, show me the full summary: each feature with its final confirmed score and commit hash, and any features that needed extra rounds. All work is committed locally on the current branch and has not been pushed or merged. Do not push or merge anything.
