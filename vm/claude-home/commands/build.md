Run a multi-feature build for: $ARGUMENTS

LEADING KEYWORDS (zero or more, in any order, before the actual request):
- mode: "auto" -> run straight through, only stopping when a feature fails to clear the bar. "checkpoint" (default) -> pause for my sign-off after each feature before starting the next.
- testing policy: "tests" -> automated tests are required for this build. "notests" -> no tests even if the repo has some. If neither is given, the policy is "follow-repo": use tests only if the repo already has a test harness, otherwise none.
Strip any recognised leading keywords and treat the remainder as the build request. Default mode is checkpoint; default testing policy is follow-repo.

Settings: threshold = 90, max iterations per feature = 4. The subagents do NOT know the threshold. You own it.

Git policy: you commit locally after each passing feature so I have a rollback point per feature, but you NEVER branch, push, or merge — those stay my decision. All commits land on the current branch and never leave this machine. You may run git init, git add, git commit, git diff, and git status. You may NOT run git checkout, branch, push, merge, or remote — never add or modify a remote, and leave any existing remote untouched.

GIT GUARD (do this once, before the first commit of the run): run `git status`. If it reports this is not a git repository, run `git init` — local only, no remote. Make sure a .gitignore exists and excludes `.pipeline/`, `node_modules/`, and the build output directory; create or append it if needed. The .pipeline/ folder must be gitignored so pipeline scratch files never land in my repo. (For a fresh build the SCAFFOLD feature does this; the guard just makes sure it is true before any `git add`.)

Set up: make sure the .pipeline/ folder exists.

PIPELINE FILE RULE (read this once and obey it the whole run): within a single feature's iterations you NEVER delete spec.md, changes.md, score.md, or review.md. Each stage overwrites its own file every iteration, and the planner and coder read the previous iteration's review.md and score.md to revise — deleting them mid-feature throws away the reviewer's notes, which is the whole feedback loop. The only reset is the per-feature ARCHIVE step below.

STAGE 1 - PLAN
Delegate to the architect subagent with the build request AND the resolved testing policy. Wait for .pipeline/plan.md. If it has OPEN QUESTIONS, stop and show them to me; do not continue.
Read plan.md. Record the ordered feature list and the testing policy in .pipeline/build-state.md with every feature marked PENDING.

STAGE 2 - BUILD EACH FEATURE IN ORDER
For each feature in the plan, in order:

  ARCHIVE & RESET (instead of deleting): if .pipeline/review.md exists from the previous feature, move it together with the previous feature's spec.md, changes.md, and score.md into .pipeline/history/<feature-number>-<short-slug>/ . This clears the working files for the new feature (so the planner sees a fresh request) while preserving the reviewer's notes for audit. Do not touch plan.md or build-state.md.

  CASE A - the feature title starts with SCAFFOLD:
    1. Delegate to the planner subagent with this feature, telling it FRESH request and the testing policy. Wait for .pipeline/spec.md.
    2. Delegate to the coder subagent. Wait for .pipeline/changes.md.
    3. Run the project's build and linter yourself (and the test command, if the scaffold set one up). If all are clean: the scaffold is done — run the GIT GUARD, then stage everything and commit it with the message "scaffold: project skeleton" as the baseline rollback point. If not clean, send it back to the planner with the errors, up to 2 more times. If it still fails, STOP the whole build and flag it to me with the errors. Do not score this feature.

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
    - If it hit STOPPED AT CAP: STOP THE WHOLE BUILD HERE. Later features depend on this one, so do not continue. Leave the failed feature's changes uncommitted on top of the last good commit so I can inspect or discard them. Run git diff --stat, summarise the most recent change, quote the reviewer's CONFIRMED SCORE and IMPROVEMENTS, and tell me the branch I am on. Say plainly that this feature did not meet the bar and needs my review before the build can go on.
    - Otherwise the feature passed. Run the GIT GUARD if you have not yet this run, stage all changes and commit them on the current branch with the message "feat: <feature title>". Mark it DONE in .pipeline/build-state.md and record its final score and the commit hash there. Do not push or merge.
    - Then, if the mode is checkpoint: pause, report this feature's final score and commit hash, run git diff so I can see what just landed, and wait for me to approve before starting the next feature.
    - If the mode is auto: continue straight to the next feature.

STAGE 3 - DONE
When every feature is DONE, show me the full summary: each feature with its final confirmed score and its commit hash, and any features that needed extra rounds. All work is committed locally on the current branch and has not been pushed or merged — branching, pushing, and merging are mine to do. Do not push or merge anything.
