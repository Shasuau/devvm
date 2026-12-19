# Fixed rules (the gate)

Always true, in every app. Never changed per project. A failure blocks "done" (stage 5).
Only three grades are allowed here:

- **Geometry**: pure geometry, consistency or honesty logic; needs no study.
- **Standard**: a formal, adopted standard (WCAG 2.2 AA, Core Web Vitals).
- **Evidence**: a measured study or tested guidance.

"Check" names the stage 5 check (`C..` in `stages/05_checks.md`) or says `review` when only a
reader can confirm it (stage 6). The *values* the rules refer to (which spacing steps, which
radii) are defaults or purpose choices; the *laws* below are not.

## A. Geometry and consistency

| ID | Rule | Why | Check | Grade / source |
| --- | --- | --- | --- | --- |
| F1 | **Tokens only.** Every spacing, size, radius, font size, weight, font family, colour and shadow is a token from the project's token file, or a `calc()` of tokens. No off-scale values, no raw hex or px in components. | Coherence is never leaving a closed set; drift is countable. | C7 | Geometry (consistency); the closed-set model is Convention across [Carbon](https://carbondesignsystem.com/elements/spacing/overview/), [shadcn/ui](https://ui.shadcn.com/docs/theming), [Design Tokens Format](https://www.designtokens.org/tr/drafts/format/) |
| F2 | **Nested radius.** For an element sitting in a rounded container's corner: inner radius = max(0, outer radius − the padding/gap between them). An inner radius is never larger than its container's. | Only then are the two curves concentric; anything else leaves an uneven band at the corner. | C8 | Geometry |
| F3 | **Equal sibling gaps.** All gaps between sibling items in the same group (buttons in a row, selectors, cards in a grid, fields in a block, list rows) are identical. | Equal spacing reads as equal weight; an odd gap reads as a mistake or a false grouping. | C9 | Geometry; [Carbon](https://carbondesignsystem.com/elements/spacing/overview/) |
| F4 | **Proximity.** Space between groups is larger than space within a group. A heading sits closer to its own content than to the section before it. | Proximity overrides colour and shape as a grouping cue. | C9 | Evidence-based guidance, [NN/g](https://www.nngroup.com/articles/gestalt-proximity/) |
| F5 | **One height per row.** Controls that sit in the same row (buttons, inputs, selects, segmented controls) share one height. | Mixed heights break the row's baseline and look unfinished. | C10 | Geometry |
| F6 | **One alignment line per column.** Items stacked in a column share one left edge (numbers: one right edge). No near-miss offsets. | Edges are how the eye finds structure; a 2px miss reads as an error. | C11 | Geometry |
| F7 | **Same component, same look.** One component variant has one set of values (height, padding, radius, type style, colours, states) everywhere it appears. | Consistency heuristic; users learn a control once. | C7, review | Geometry (consistency); [NN/g](https://www.nngroup.com/articles/ten-usability-heuristics/) |
| F8 | **Icon size follows text.** Each text size has one icon size, set in the tokens; icons in the same row are the same size. | A second, unrelated size system breaks alignment. | C12 | Geometry (the size mapping itself is a default, D-icons) |
| F9 | **No two-way scrolling.** Content reflows at 320 CSS px wide and with text at 200%, with no horizontal page scroll and nothing clipped. | People zoom; small phones exist. | C2, C16 | Standard, [WCAG 2.2](https://www.w3.org/TR/WCAG22/) |

Notes on F2:

- Write inner radii as `calc(var(--radius-outer) - var(--space-n))` clamped at 0, so the rule
  holds by construction (`max(0px, calc(...))`).
- The gap is the distance between the inner element's edge and the container's inner edge.
- Fully round shapes (circle avatars, switch thumbs, pills using `--radius-full`) are shapes,
  not corner radii, and are exempt. Everything else follows the rule.

## B. Accessibility (WCAG 2.2 AA and platform minimums)

| ID | Rule | Why | Check | Grade / source |
| --- | --- | --- | --- | --- |
| F10 | **Text contrast ≥ 4.5:1.** 3:1 only for large text (about 24px regular or 19px bold and up). Applies to secondary, placeholder and dark-mode text too. | Low contrast is the most common detected failure (83.9% of top home pages). | C4 | Standard, [WCAG 2.2](https://www.w3.org/TR/WCAG22/); [WebAIM](https://webaim.org/projects/million/) |
| F11 | **UI parts ≥ 3:1** against adjacent colours: input borders, meaningful icons, focus rings. | A control nobody can see is not a control. | C4 | Standard, [WCAG 2.2](https://www.w3.org/TR/WCAG22/) |
| F12 | **Never meaning by colour alone.** Status, errors and selection add text, an icon or a shape. | Colour-blind users; sunlight; greyscale. | review | Standard, [WCAG 2.2](https://www.w3.org/TR/WCAG22/) |
| F13 | **Touch targets ≥ 44×44px, 48px by default** with 8px between them. The icon may stay 24px inside a padded hit area. On pointer-only dense desktop UI the floor is 24×24px. | Fingers; accuracy is worst at edges and corners. | C3 | Standard, [WCAG 2.5.8](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html); [Apple HIG](https://developer.apple.com/design/human-interface-guidelines/accessibility); [web.dev](https://web.dev/articles/accessible-tap-targets) |
| F14 | **Inputs ≥ 16px text on mobile.** | Smaller text makes iOS Safari zoom on focus. | C5 | Evidence (developer-attested, not Apple-documented), [CSS-Tricks](https://css-tricks.com/?p=339455) |
| F15 | **Never disable zoom.** No `user-scalable=no`, and no `maximum-scale` that stops text reaching 200% (leave it out). | Zoom is an accessibility tool. | C6 | Standard, [MDN](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element) |
| F16 | **Keyboard works.** Everything operable by keyboard, focus always visible, no traps, focus never fully hidden under a sticky bar. | Required; also the power-user path. | C13 | Standard, [W3C](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa) |
| F17 | **Visible labels.** Every field has a visible label above it; a placeholder is never the label. Every control has an accessible name. | Placeholder-labels strain memory and hide errors; missing labels are on 51% of home pages. | C14 | Evidence, [NN/g](https://www.nngroup.com/articles/form-design-placeholders/); [WebAIM](https://webaim.org/projects/million/) |
| F18 | **Gestures have a tap.** Every drag, swipe or hover action has a single tap/click equivalent. | Gestures are invisible; hover does not exist on touch. | review | Standard, [W3C](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/) |
| F19 | **Motion can stop.** Honour `prefers-reduced-motion`; anything that moves by itself for over 5s can be paused. | Motion sickness, distraction. | C15 | Standard for pause; reduced-motion is AAA but recommended, [W3C](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa) |
| F20 | **Status reaches screen readers** without moving focus: `role="status"` for results, `role="alert"` for errors. | Otherwise the message does not exist for them. | C14 | Standard, [W3C](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html) |
| F21 | **Native first.** Use native elements (`button`, `a`, `input`, `select`, `dialog`); no ARIA role on a `div` without the full keyboard behaviour. | No ARIA is better than bad ARIA; pages with ARIA average more errors. | review | Standard guidance, [W3C APG](https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/) |

## C. Behaviour with measured evidence

| ID | Rule | Why | Check | Grade / source |
| --- | --- | --- | --- | --- |
| F22 | **Navigation stays visible.** On desktop widths the main navigation is on screen: no hamburger. On phones the top-level destinations are visible and only overflow is hidden. | Hidden nav: used 27% vs 48-50% on desktop, tasks at least 39% slower; phones 57% vs 86%. | C17 | Evidence (2015-16, 179 participants), [NN/g](https://www.nngroup.com/articles/hamburger-menus/) |
| F23 | **Every data screen designs its states:** loading, empty (first use and no results), error, success, offline/stale, partial. Each state shows what the table below says. | The non-happy states decide whether the product feels trustworthy. | C19 | Evidence and Standard for loading and error; the rest Convention, sources in the table below |
| F24 | **Feedback follows the three time limits.** Under 1s: no spinner. Over about 1s: an indicator. Over 10s: progress or items-so-far, plus cancel. | 0.1s feels instant, 1s keeps flow, 10s is the attention limit. | C19, review | Evidence, [NN/g](https://www.nngroup.com/articles/response-times-3-important-limits/) |
| F25 | **Confirm only the irreversible.** A confirmation dialog appears only before serious, irreversible actions; everything else gets undo. The dialog names the item and the consequence, and buttons say the outcome ("Delete file" / "Keep file"). | Routine confirmations train people to click through. | review | Evidence-based guidance, [NN/g](https://www.nngroup.com/articles/confirmation-dialog/); Standard, [WCAG 3.3.4](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa) |
| F26 | **Errors help.** Say what went wrong and how to fix it, next to the cause, with the user's input kept. Never "Something went wrong", never colour alone. | Tested wording; lost input is the costliest error. | C19, review | Evidence and Standard, [GOV.UK](https://design-system.service.gov.uk/components/error-message/); [NN/g](https://www.nngroup.com/articles/error-message-guidelines/) |
| F27 | **Layout does not jump.** Cumulative Layout Shift ≤ 0.1. Images and embeds have explicit dimensions. | Core Web Vital; things moving under the finger cause wrong taps. | C18 | Standard, [web.dev](https://web.dev/articles/vitals) |
| F28 | **No invented proof.** Never invent testimonials, logos, user counts or statistics. No real proof, no slot. | It is a lie; credibility rests on specific, verifiable proof. | review | Geometry (honesty logic, needs no study); [Unbounce](https://unbounce.com/landing-pages/why-people-dont-trust-your-landing-page-testimonials/) |

## State table for F23

| State | Must show | Must not | Grade / source |
| --- | --- | --- | --- |
| Loading < 1s | Nothing extra | Flash a spinner or skeleton | Evidence-based, [NN/g](https://www.nngroup.com/articles/skeleton-screens/) |
| Loading 2-10s | Skeleton shaped like the real page, or a spinner for one module | Frame-only skeleton; "No records" while loading | Expert guidance, [NN/g](https://www.nngroup.com/articles/skeleton-screens/) |
| Loading > 10s | Progress with an estimate, or items so far, plus cancel | Bare spinner | Evidence, [NN/g](https://www.nngroup.com/articles/response-times-3-important-limits/) |
| Empty, first use | What the area is for, how it fills, a button to start | Blank area | Expert guidance, [NN/g](https://www.nngroup.com/articles/empty-state-interface-design/) |
| Empty, no results | That the filter matched nothing, and how to widen it | The first-use message | Synthesis from the same source |
| Error, fixable | What went wrong, how to fix it, next to the cause, input kept | "Something went wrong"; colour alone | Evidence and Standard, [GOV.UK](https://design-system.service.gov.uk/components/error-message/) |
| Error, not fixable | A dedicated page or state in plain words | A field-validation message | Convention, [GOV.UK](https://design-system.service.gov.uk/components/error-message/) |
| Success | The result itself for simple actions; a persistent banner for complex ones | A toast as the only record of something important | Convention, [GitHub Primer](https://primer.style/accessibility/toasts/) |
| Offline / stale | What still works, what is queued, last-updated time; "saved on this device" shown differently from synced | A full-screen blocking loader | Convention, [web.dev](https://web.dev/articles/offline-ux-design-guidelines) |
| Partial | The data that loaded, a marked gap, retry for the failed part | Failing the whole screen | Synthesis |

The law (F23) is that each state is *designed and built*. A screen with no network data (a
static settings page) lists the states that cannot occur as `n/a` with a reason in
`02_structure.md`.

## What is deliberately not here

Taste, distinctiveness and "does it look AI-made" are Opinion and never gate. Heuristics are
questions with a severity rating (stage 6), not pass/fail: a violation is not automatically a
problem ([NN/g](https://www.nngroup.com/articles/how-to-conduct-a-heuristic-evaluation/)).
