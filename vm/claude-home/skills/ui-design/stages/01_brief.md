# Stage 1: Brief

**Reads:** the project's `docs/plan/` (if any), the user's request. **Writes:**
`docs/design/01_brief.md`. **Then:** stop for the user (unless unattended).

The brief supplies the layer nothing else can: who this is for, and the purpose choices. An
empty brief is where the generic look comes from; see `reference/ai-look.md` section 2.

## Steps

1. Interview the user: one question at a time, at most about 5, only for what the plan files
   do not already answer. Unattended: answer from the plan files and mark the rest `assumed`.
2. Write each need in the user's words: "I need to [do something] so that [why]". A need names
   the problem, not a solution ("needs a reminder", not "needs an email").
3. Write job stories: situation, motivation, the user's worry.
4. List the top tasks (about ten at most): the things that mean the product failed if users
   cannot do them, including what users do when things go wrong.
5. For each screen you already know of, name its **single primary action**.
6. Mark every answer with its evidence level: `observed` (watched a real person), `data`
   (from logs or numbers) or `assumed`.
7. Make the **purpose choices** explicitly. Rules:
   - Name exact fonts, with fallbacks and a one-line reason. "A clean sans" is not an answer.
   - Give exact colour values (hex or OKLCH) with roles. Check each text/background pair
     against 4.5:1 now, not later.
   - Name one or two references and what to take from each.
   - Name what the product must **not** resemble. This backs up the positive choices; it never
     replaces them.
   - Tools get the productive type set, marketing gets the expressive set (default R7).
   - Never copy a reference's logo, name or protected assets; take its qualities.
8. List which defaults (from `reference/defaults.md`) this project changes, and why. Anything
   not listed stays as the default.
9. Write the not-doing list.
10. Summarise in about 8 lines for the user and ask "is this right?". Update `STATUS.md`.

## Template

```markdown
# Design brief: <project>

Status: draft | approved by owner on <date> | assumed (unattended, not approved)

## 1. User and situation
| Question | Answer | Evidence (observed / data / assumed) |
| --- | --- | --- |
| Who is the user? | | |
| Where and on what device do they use it? | | |
| How do they do this job today? | | |
| What have they already told us (data we must not ask for twice)? | | |

## 2. Needs and job stories
- I need to ... so that ...
- When <situation>, I want to <motivation>, so I can <outcome>. Worry: <anxiety>.

## 3. Top tasks
| # | Task | What can go wrong | Evidence |
| --- | --- | --- | --- |
| 1 | | | |

## 4. Surfaces
Tick all that apply: [ ] web app / PWA  [ ] mobile-first screens  [ ] marketing / landing
[ ] admin / internal tool. Primary surface: ...

## 5. Screens known so far
| Screen | Top task it serves | The single primary action |
| --- | --- | --- |

## 6. Constraints
Stack and component library; existing brand assets; devices and browsers; offline needed?;
dark mode (default: follow the system); languages; accessibility needs beyond WCAG 2.2 AA.

## 7. Purpose choices
| Choice | Decision (exact) | Why |
| --- | --- | --- |
| Heading font | `<name>`, fallbacks `<...>` | |
| Body / UI font | `<name>`, fallbacks `<...>` | |
| Type set | productive / expressive / both (which surface gets which) | |
| Sizes in use | e.g. 14 / 16 / 20 / 24 | |
| Weights | e.g. 400 / 600 | |
| Background | `#......` | |
| Surface | `#......` | |
| Text | `#......` (ratio on background: x.x:1) | |
| Secondary text | `#......` (ratio: x.x:1, must be ≥ 4.5) | |
| Primary | `#......` + text on it `#......` (ratio: x.x:1) | |
| Accent (optional) | `#......` | |
| Danger / warning / success | `#......` / `#......` / `#......` | |
| Dark mode | values for the same roles, or "none, because ..." | |
| Density | compact 32 / default 40 / touch 48 | |
| Corner style | base radius ... px | |
| Tone of voice | three adjectives + one sample sentence (an error message) | |
| Motion | the one motion moment, or "none" | |
| Reference 1 | <named product / publication / object>: take <what> | |
| Reference 2 (optional) | | |
| Must NOT resemble | <named>, because ... | |

## 8. Defaults changed
| Default ID | New value | Why |
| --- | --- | --- |
(none = all defaults in `reference/defaults.md` apply)

## 9. Not doing
- ...

## 10. How we will know it works
- The owner (or a named user) completes top tasks 1-n unaided.

## Assumptions
- <anything decided without the user, marked `assumed`>
```

## Done when

- [ ] Every row in section 7 has an exact value; no adjectives standing in for a decision.
- [ ] Every text colour pair shows its ratio and passes.
- [ ] Each screen has exactly one primary action.
- [ ] Each answer has an evidence level.
- [ ] The owner approved, or the status line says `assumed`.
