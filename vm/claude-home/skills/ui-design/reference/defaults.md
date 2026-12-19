# Defaults

Every row here is a **default — change once per project in `03_direction.md`** (record the
change and the reason in `01_brief.md` under "Defaults changed", put the new value in the token
file, then apply it everywhere). A default that is not changed there is in force.

Grades: **Evidence** (measured), **Convention** (major design systems or platforms agree),
**Opinion** (practitioner view), **Synthesis** (assembled by the researchers or this playbook
from several sources; reasoned, not tested).

Defaults never override a fixed rule: a changed type colour still passes 4.5:1, a changed
spacing scale is still a closed scale.

## 1. The ten conflict rulings

Sources disagree on these. Each ruling is Synthesis. Each is a default — change once per
project in `03_direction.md`.

| ID | Conflict | Positions | Default ruling |
| --- | --- | --- | --- |
| R1 | Validation timing | [Baymard](https://baymard.com/blog/inline-form-validation): on blur. [GOV.UK](https://design-system.service.gov.uk/patterns/validation/): on submit only. | On blur only for fields with a clear format rule; everything on submit; re-check per keystroke once an error shows; never flag mid-typing. Accessibility-critical forms: submit only. |
| R2 | Wizard step list | [NN/g](https://www.nngroup.com/articles/wizards/): show it. [GOV.UK](https://design-system.service.gov.uk/patterns/question-pages/): test without it first. | Show for short, fixed flows; omit for branching flows. Frequent expert tasks are one page, not a wizard. |
| R3 | Toasts | [Primer](https://primer.style/accessibility/toasts/): avoid. [Carbon](https://carbondesignsystem.com/components/notification/usage/): fine for non-critical. | A toast may confirm; it is never the only record of anything the user needs. |
| R4 | Zebra stripes | [NN/g](https://www.nngroup.com/articles/data-tables/): an aid. [A List Apart](https://alistapart.com/article/web-typography-tables/), [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables): avoid. | No stripes in interactive tables; hover highlight instead. |
| R5 | Secondary text colour | Design systems: lighter. [NN/g](https://www.nngroup.com/articles/low-contrast/): low contrast harms. | Lighter is fine if it still passes 4.5:1. De-emphasise with size and placement first. |
| R6 | Fonts | [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills), [Butterick](https://practicaltypography.com/summary-of-key-rules.html): avoid system fonts. [web.dev](https://web.dev/learn/pwa/app-design): use them in PWAs. | A chosen brand face for marketing and headings; the system stack or one open UI family for dense app text. The faces themselves are a purpose choice. |
| R7 | Type contrast | Anthropic: 3x size jumps. [NN/g](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/): at most 3 sizes per view. | Expressive scale for marketing, productive scale for tools ([Carbon](https://carbondesignsystem.com/elements/typography/overview/) model). |
| R8 | Primary action on phones | Folk thumb zone: bottom. [Hoober](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php): centre is easiest. | Put the action on the row or card it acts on; a sticky bottom button only if it is large. |
| R9 | Call to action in the hero | [NN/g](https://www.nngroup.com/articles/scrolling-and-attention/): keep it above the fold. [CRE](https://conversion-rate-experts.com/removing-cta-win-report/): removal raised conversion 39%. | A low-commitment ask in the hero; the full ask after the proof. |
| R10 | Breakpoints | [Android size classes](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes) vs [Tailwind](https://tailwindcss.com/docs/theme) defaults. | One set per project, recorded. Default set: Android classes (section 5). |

## 2. Spacing

| ID | Default | Grade / source |
| --- | --- | --- |
| D-space | Scale `4, 8, 12, 16, 24, 32, 48, 64, 96` px on a 4px base. | Synthesis from [Carbon](https://carbondesignsystem.com/elements/spacing/overview/), [GOV.UK](https://design-system.service.gov.uk/styles/spacing/), [Tailwind](https://tailwindcss.com/docs/theme) |
| D-group | Between-group space is about 2x within-group space (one or more scale steps up). | Synthesis; no source states a number |
| D-resp-space | On small screens keep small gaps fixed; shrink only large gaps, roughly to two thirds. | Convention, [GOV.UK](https://design-system.service.gov.uk/styles/spacing/) |
| D-target-gap | 8px between touch targets. | Convention, [web.dev](https://web.dev/articles/accessible-tap-targets) |
| D-separate | To separate content use, in order: spacing, then a tint, then a 1px border, then a shadow only for things that float. Not border + shadow + tint together. | Synthesis; [NN/g](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/) |

## 3. Type

| ID | Default | Grade / source |
| --- | --- | --- |
| D-body | 16px for app body and inputs; 14px only for dense tables and secondary text; 18-20px for long reading; nothing under 12px. | Convention, [Tailwind](https://tailwindcss.com/docs/theme); [Android Developers](https://developer.android.com/develop/ui/compose/designsystems/material3) |
| D-scale | All sizes come from `12, 14, 16, 18, 20, 24, 30 or 32, 36, 48, 60`. 5-7 sizes per product. | Synthesis |
| D-scale-productive | Tools: `12, 14, 16, 20, 24, 32`; fixed sizes; at most about 3 sizes per screen. | Synthesis subset; 3-per-view is a rule of thumb, [NN/g](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/) |
| D-scale-expressive | Marketing: `16, 20, 24, 36, 48, 60`; headings may jump 3x or more over body and shrink on small screens. | Synthesis subset; 3x jumps are Opinion, [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills) |
| D-leading | Line height about 1.4-1.5 body, 1.1-1.3 headings, 1.0-1.12 display. | Convention, [Tailwind](https://tailwindcss.com/docs/theme); [Android Developers](https://developer.android.com/develop/ui/compose/designsystems/material3) |
| D-measure | Prose lines 50-75 characters; `max-width` near `65ch`. | Evidence, [Baymard](https://baymard.com/blog/line-length-readability); AAA ceiling of 80, [WCAG 2.2](https://www.w3.org/TR/WCAG22/) |
| D-weights | Two or three weights. No thin weights for UI text. | Convention, [Carbon](https://carbondesignsystem.com/elements/typography/overview/); [Apple HIG](https://developer.apple.com/design/human-interface-guidelines/typography) |
| D-caps | All caps for less than one line, with 5-12% added letter spacing. | Opinion, [Practical Typography](https://practicaltypography.com/summary-of-key-rules.html) |
| D-families | At most two font families. | Synthesis (no authoritative pairing source found) |
| D-numbers | Numeric columns use tabular figures, right-aligned. | Convention, [A List Apart](https://alistapart.com/article/web-typography-tables/) |
| D-copy | Concise, scannable, objective copy; headings carry the message. Errors avoid jargon, blame, "please", "sorry", "invalid", "oops". | Evidence, [NN/g](https://www.nngroup.com/articles/how-users-read-on-the-web/); [GOV.UK](https://design-system.service.gov.uk/components/error-message/) |

## 4. Colour, radius, elevation, icons, motion

| ID | Default | Grade / source |
| --- | --- | --- |
| D-roles | Colour is roles, not raw values: a neutral scale does most of the work, one primary, semantic colours only where the meaning applies. Every surface role has a paired foreground that passes contrast. | Convention, [shadcn/ui](https://ui.shadcn.com/docs/theming); [Refactoring UI](https://www.refactoringui.com/previews/building-your-color-palette) |
| D-budget | At most two primary and two secondary colours; at most two large elements per view. | Opinion (rule of thumb), [NN/g](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/) |
| D-dark | Dark mode is a second mapping of the same roles and follows `prefers-color-scheme`: dark grey base (not pure black), lighter surfaces for higher layers, lighter and less saturated accents, every pair re-checked. | Evidence (survey of 115 users) and Synthesis recipe, [NN/g](https://www.nngroup.com/articles/dark-mode-users-issues/) |
| D-calm | Tools look mostly neutral when healthy; colour is spent on exceptions. | Synthesis; [Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/) |
| D-radius | One base radius derives the rest. Pick 3-5 steps from `2, 4, 6, 8, 12, 16, 24, 32` px, plus `0` and `full`. Nested radii are computed (fixed rule F2), not picked. | Convention, [shadcn/ui](https://ui.shadcn.com/docs/theming); [Tailwind](https://tailwindcss.com/docs/theme) |
| D-elevation | 3-4 levels: none (page), small (raised card), medium (menus, popovers), large (dialogs). Low-alpha, downward, two-layer shadows. In dark mode show height with lighter surfaces. | Convention / Synthesis, [Tailwind](https://tailwindcss.com/docs/theme); [NN/g](https://www.nngroup.com/articles/dark-mode-users-issues/) |
| D-icons | Icon box = the line height of the text beside it; 24px inside touch targets. One icon family. Icons carry a visible text label unless universal (home, print, search). No emoji as icons. | Size mapping is Synthesis; labels are Evidence, [NN/g](https://www.nngroup.com/articles/icon-usability/) |
| D-motion | One orchestrated motion moment per page, not scattered micro-interactions. Durations and easings are a small fixed token set; **no sourced values exist in the research**, so the project sets them in stage 3. | Opinion, [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills) |

## 5. Breakpoints, density, control heights

| ID | Default | Grade / source |
| --- | --- | --- |
| D-breakpoints | Window classes: compact < 600, medium 600-839, expanded 840-1199, large 1200-1599, extra-large ≥ 1600. Two panes side by side from 840. | Convention (tested by the platform), [Android Developers](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes) |
| D-queries | Media queries for the shell, container queries for components. | Convention, [MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_containment/Container_queries) |
| D-density | Row heights: 40px default, 32px compact, 48px on touch. Dense cells: 8-12px padding, 14px text. Marketing sections: 64-96px apart. | Convention, [Carbon](https://carbondesignsystem.com/components/data-table/usage/); disputed ([Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables) calls 40 condensed); no task-time evidence |
| D-control-h | Control heights: 32 (compact, pointer only), 40 (default desktop), 48 (touch). One set per project. | Synthesis from Carbon row sizes and the 48px target |
| D-viewport | Full-height layouts use `100dvh`/`100svh`, never `100vh`. | Convention, [web.dev](https://web.dev/blog/viewport-units) |

## 6. Navigation and layout patterns

| ID | Default | Grade / source |
| --- | --- | --- |
| D-shell | Web app from 840px: always-visible left sidebar or top bar, neutral in colour so content carries the weight. | Evidence for visible ([NN/g](https://www.nngroup.com/articles/hamburger-menus/)); sidebar vs top is Convention, [Linear](https://linear.app/now/how-we-redesigned-the-linear-ui) |
| D-phone-nav | Phone: labelled bottom bar with 3-5 destinations, navigation only, never actions. | Convention, [Apple HIG](https://developer.apple.com/design/human-interface-guidelines/tab-bars); [Android Developers](https://developer.android.com/develop/ui/compose/components/navigation-bar) |
| D-crumbs | Breadcrumbs only in deep hierarchies; flat apps mark the current section. | Convention, [NN/g](https://www.nngroup.com/articles/breadcrumbs/) |
| D-container | Modal: must be answered now, or irreversible. Side pane: view or lightly edit one item from a list. Popover/supporting pane: settings of the thing on screen. Full page: long or multi-step work. Inline: errors to fix. Modals never open modals. | Synthesis; [NN/g](https://www.nngroup.com/articles/modal-nonmodal-dialog/); [Atlassian](https://atlassian.design/components/modal-dialog/usage) |
| D-button-order | Dialog buttons on the right, primary furthest right. | Convention (differs by platform), [Atlassian](https://atlassian.design/components/modal-dialog/usage) |
| D-selection | The selected item lives in the URL or app state, never in the layout. | Convention, [Android Developers](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts) |
| D-disclosure | Progressive disclosure: frequent things up front, at most two levels. | Evidence-based guidance, [NN/g](https://www.nngroup.com/articles/progressive-disclosure/) |
| D-sheet | Bottom sheets: Back closes it, a visible close button, never stacked, short interactions. | Evidence (tested), [NN/g](https://www.nngroup.com/articles/bottom-sheet/) |
| D-swipe | Row swipes only for destructive actions with undo or a confirming tap. | Convention, [NN/g](https://www.nngroup.com/articles/contextual-swipe/) |
| D-optimistic | Direct manipulation updates the screen at once and syncs in the background; unsynced changes look different from synced. | Convention, [web.dev](https://web.dev/articles/offline-ux-design-guidelines) |
| D-keys | `/` search, `?` shortcut list, Ctrl/Cmd+K command palette; no shortcuts on destructive confirmed actions. | Convention, [Google Calendar Help](https://support.google.com/calendar/answer/37034); [Dynatrace](https://developer.dynatrace.com/develop/guides/keyboard-shortcuts/plan-keyboard-shortcuts/) |
| D-pwa | `display: standalone`; in-app back; route-specific `<title>`; `viewport-fit=cover` + `env(safe-area-inset-*)`; no install or notification prompt on first load or mid-flow. | Convention, [web.dev](https://web.dev/learn/pwa/app-design); [web.dev](https://web.dev/articles/promote-install); [web.dev](https://web.dev/articles/push-notifications-permissions-ux) |

## 7. Forms

| ID | Default | Grade / source |
| --- | --- | --- |
| D-fields | Ask for less; cut every field that is not needed. | Evidence, [Baymard](https://baymard.com/blog/checkout-flow-average-form-fields) |
| D-optional | Mark optional fields "(optional)"; no asterisk on required ones. | Convention, [GOV.UK](https://design-system.service.gov.uk/patterns/question-pages/) |
| D-error-page | On error: all answers kept, a summary at the top that takes focus, a specific message beside each field; validate again on the server; accept messy input. | Evidence (tested pattern), [GOV.UK](https://design-system.service.gov.uk/patterns/validation/) |
| D-input-attrs | Correct `type`, `inputmode`, `autocomplete`; not `type="number"` for codes and IDs; allow paste and password managers; submit stays reachable with the keyboard open. | Convention / Standard, [web.dev](https://web.dev/articles/sign-in-form-best-practices); [W3C](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/) |

## 8. Tables, dashboards, admin

| ID | Default | Grade / source |
| --- | --- | --- |
| D-table | First column is a human-readable identifier; header and first column freeze when the table overflows; active filters are shown; text left, numbers right, nothing centred; thin light rules in one direction. | Convention, [NN/g](https://www.nngroup.com/articles/data-tables/); [A List Apart](https://alistapart.com/article/web-typography-tables/) |
| D-row-actions | Up to two inline row actions, the rest in a visible overflow menu (never hover-only); selecting rows raises a batch bar. | Convention, [Carbon](https://carbondesignsystem.com/components/data-table/usage/) |
| D-paging | Pagination, not infinite scroll, wherever people find, re-find or compare (logs, histories). | Evidence-based guidance, [NN/g](https://www.nngroup.com/articles/infinite-scrolling-tips/) |
| D-table-phone | On phones lock the label column and cut a column off visibly to signpost sideways scroll. | Convention, [NN/g](https://www.nngroup.com/articles/mobile-tables/) |
| D-charts | Bars and lines; no pies, gauges, 3D or colour-as-quantity; at most five lines per chart; offer a table view. | Evidence-based guidance, [NN/g](https://www.nngroup.com/articles/dashboards-preattentive/); [Primer](https://primer.style/product/ui-patterns/data-visualization/) |
| D-status | Status = icon + shape + colour + text, fixed colour vocabulary, shown only when action is needed, no more than five or six on screen. | Convention, [Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/) |
| D-destructive | Dialog title "Verb + Noun", consequence and resource named, "cannot be undone" only when true, confirm label repeats the title. Typed confirmation only for the rarest, most dangerous actions. | Convention, [Vercel Geist](https://vercel.com/geist/destructive-action-modal); [NN/g](https://www.nngroup.com/articles/confirmation-dialog/) |
| D-agent-approval | For agent-proposed actions: no answer means abort; every decision goes to an append-only log. | Opinion (community article), [AWS Builder Center](https://builder.aws.com/content/3Ld3UC6x9JtcEaL1Q31Lt49e0lf/keep-the-friction-where-it-matters-designing-confirmations-by-reversibility-not-convenience) |
| D-time | Relative time for recent events with the absolute timestamp one hover/tap away; one stated time zone. | Convention, [Primer](https://primer.style/product/components/relative-time/); time zone supported by examples only |

## 9. Marketing pages

| ID | Default | Grade / source |
| --- | --- | --- |
| D-first-screen | Core message and the primary (low-commitment) action in the first screen; clear section headings; no "false floor" that looks like the page end. | Evidence, [NN/g](https://www.nngroup.com/articles/scrolling-and-attention/) |
| D-order | Order sections by the visitor's questions. There is no proven universal section order. | Synthesis; the usual hero-logos-features-pricing-FAQ order is untested Convention |
| D-images | Show the real product and real people; no decorative stock images. | Evidence, [NN/g](https://www.nngroup.com/articles/photos-as-web-content/) |
| D-reading-level | Plain copy at about a fifth-to-seventh grade reading level. | Opinion-grade data (one vendor, correlational, seen in summary), [Unbounce](https://unbounce.com/conversion-benchmark-report/) |
| D-vitals | LCP ≤ 2.5s, INP ≤ 200ms (CLS is fixed rule F27). Hero image is an `<img>` in the HTML with explicit size and high fetch priority, never lazy-loaded. | Standard, [web.dev](https://web.dev/articles/vitals); [web.dev](https://web.dev/articles/fetch-priority). Kept as a default because lab tools cannot measure INP. |

## 10. Process defaults

| ID | Default | Grade / source |
| --- | --- | --- |
| D-viewports | Check at 375×812, 768×1024, 1440×900, plus 320 wide, dark mode and 200% text. | 375 and 1440 are Opinion ([freeCodeCamp](https://www.freecodecamp.org/news/how-to-make-your-coding-agent-check-its-work-in-the-browser/)); the rest is an unsourced extension (Synthesis); 320 and 200% come from WCAG |
| D-lint | Generic-look lint flags at 4 or more tells. | Evidence for the threshold as a working cut-off, [Adrian Krebs](https://adriankrebs.ch/blog/design-slop/) |
| D-rounds | At most 2-3 fix rounds; keep a revision only if it is better. | Evidence from one small-model study, may not transfer, [ReLook](https://huggingface.co/papers/2510.11498) |
| D-severity | Severity 0-4; one rater is unreliable, the mean of three is adequate. | Evidence, [NN/g](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/) |
| D-top-tasks | About ten top tasks per product; five people surface about 85% of problems (a model average). | Evidence (1990s model), [NN/g](https://www.nngroup.com/articles/top-tasks/); [NN/g](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/) |
