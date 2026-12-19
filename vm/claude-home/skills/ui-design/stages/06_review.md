# Stage 6: Review

**Reads:** `docs/design/05_checks.md` (must show zero blocking failures), the screenshots in
`docs/design/shots/`, `01_brief.md`. **Writes:** `docs/design/06_review.md`. **Then:** stop for
the user: the owner tries the top tasks.

Stage 5 measured the floor. This stage judges **fit**: does the screen do what the brief says,
for that user? Judgement needs agreed objectives, so every finding cites the brief, a fixed
rule or a default. "I'd prefer" is not a finding.

Do not start if `05_checks.md` has open blocking failures or checks marked `not run` without
a reason. Say so and go back.

## Step 1: Screenshot critique (you, against the brief)

Look at the real screenshots (375 and 1440, every state), not the code. A blank, loading or
error screenshot where content was expected is a failure. Use the DOM for functional claims
and screenshots for visual ones. Walk each top task twice: once for flow, once for detail.

Fixed questions, answered per screen:

| # | Question | Judged against |
| --- | --- | --- |
| Q1 | In two seconds, what is this screen for, and what is the one primary action? Does it match the brief? | brief §5 |
| Q2 | Blur test: blur the screenshot (about 5, 10, 20px). Do the surviving focal points match the content ranking? Any accidental focal point? | structure §5; [NN/g](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/) |
| Q3 | Does grouping read correctly: related things together, a heading closer to its own content? | F3, F4 |
| Q4 | Is anything emphasised that should not be (more than about 3 text sizes, more than two large elements, colour without a job)? | D-budget, D-scale |
| Q5 | Do the fonts, colours, density and tone equal the brief's exact choices? Does it resemble what the brief said it must not? | brief §7 |
| Q6 | Would the user understand every label, icon and message without help? Any jargon, internal IDs, unlabelled icons? | brief §1; D-icons |
| Q7 | For each state: does the user know what happened and what to do next? | F23, F26 |
| Q8 | Is system status always visible (saving, saved, offline, selected, where am I)? | [Nielsen's heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/) |
| Q9 | Can every action be undone or escaped? Is a destructive action next to a frequent one? | F25 |
| Q10 | Is anything on screen that traces to no job story? | brief §2 |
| Q11 | Marketing only: logo-swap test: would a stranger notice if a competitor's logo replaced this one? Is every proof item real? | `reference/ai-look.md`; F28 |
| Q12 | The opinion tells: cards in cards, a different accent per card, status dots where text would say more, neon without focus, glow behind the hero? | `reference/ai-look.md` §4 |

Rate each finding with NN/g severity ([source](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/)):

| Severity | Meaning | Action |
| --- | --- | --- |
| 0 | Not a problem | none |
| 1 | Cosmetic | fix if time allows |
| 2 | Minor | fix in this round if cheap, else list |
| 3 | Major | must fix before done |
| 4 | Catastrophe | must fix before anything else |

A heuristic violation is not automatically a problem; rate it in context. A fixed-rule
violation found here is severity 3 or 4 by definition, and means a stage 5 check is missing:
add it to the script.

## Step 2: Bounded fix rounds

1. At most **2-3 rounds**. Each round: fix severity 4, then 3, then cheap 2s; re-run the whole
   stage 5 script; re-take screenshots; re-answer the questions that had findings.
2. **Keep a revision only if it is better**: fewer or lower-severity findings and no new
   stage 5 failure. Otherwise revert it. Do not keep polishing sideways; quality drops after
   2-3 rounds.
3. After the last round, list what remains open with its severity. Do not hide it.

## Step 3: Fresh-context reviewer

The author misses what the author built. Start a **separate subagent** with no conversation
history and give it **only**:

- `docs/design/01_brief.md`, `02_structure.md`, the token file,
- the screenshots (all states, 375 and 1440),
- the fixed questions and severity scale above.

Do not give it your findings, your reasoning, the code, or `05_checks.md`. Ask for: findings
per screen, each with question number, severity and what in the brief it contradicts; and the
three most serious problems overall. Run it in the foreground and wait.

- Fix its severity 3-4 findings (this counts inside the 2-3 round limit; one extra round is
  allowed if the limit was already used). Record the ones you disagree with and why; do not
  silently drop them.
- One rater's severity is unreliable; where it matters, use the mean of your rating, the
  reviewer's, and a second fresh reviewer's.
- Small change (single component or tweak): this step may be skipped; say so in the file.

## Step 4: The owner tries the top tasks

No automation replaces this, and an agent's walkthrough has never been shown to match a real
person. Give the owner:

1. Where to open it (localhost port or the staging link) and on which device (phone first if
   the brief says phone).
2. The top tasks from the brief as plain instructions, without telling them how
   ("Add a booking for Friday", not "tap the plus button").
3. A request to say where they hesitated or got stuck. Hesitation is a finding.

Record what happened in `06_review.md`. Only the owner's own try-out sets this step to `done`;
unattended runs leave it `pending` and say so in the PR text and `STATUS.md`.

## `06_review.md` template

```markdown
# Review: <project / change>

Stage 5 run: <date>, 0 blocking failures (see 05_checks.md)
This review is an agent walkthrough plus a fresh-context reviewer. It is not a usability
test. Only a person attempting the top tasks can confirm: <what, specifically>.

## Findings
| # | Screen / state | Question | Finding | Contradicts (brief § / rule / default) | Severity 0-4 | Found by (author / reviewer) | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |

## Fix rounds
| Round | Changed | Stage 5 re-run | Better? | Kept / reverted |
| --- | --- | --- | --- | --- |

## Fresh reviewer
Given: brief, structure, tokens, <n> screenshots. Not given: code, checks, author notes.
Top three problems it named: ...
Disagreements and why: ...
(or: skipped, small change)

## Still open
| Finding | Severity | Why not fixed |
| --- | --- | --- |

## Owner try-out
Status: pending | done <date>
| Top task | Completed unaided? | Where they hesitated |
| --- | --- | --- |
```

## Done when

- [ ] No open severity 3 or 4 finding.
- [ ] The fresh reviewer ran (or the skip is stated), and its findings are answered.
- [ ] Open items are listed, not hidden.
- [ ] `STATUS.md` shows stage 6 as `waiting for owner try-out` until the owner has done it.
