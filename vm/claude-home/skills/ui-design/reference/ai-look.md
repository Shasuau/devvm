# The generic ("AI-made") look

The generic look is not a style. It is what is left when nobody made a decision and the most
common defaults filled the gap. This file is Opinion-grade almost throughout: one measured
study exists. It never gates on its own; the lint below produces a flag, and the cure is always
a decision in the brief, not polish.

## 1. Why it happens

- **Distributional convergence.** Safe choices dominate training data, so unguided output
  samples from the centre: Inter, purple gradients on white, predictable layouts. Opinion
  (vendor, qualitative), [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills).
- **Stack defaults.** The framework's default font, palette and component styles ship unchanged.
- **A vague brief.** Every choice left open is filled by the commonest answer.

## 2. Why ban-lists fail, and what works

Banning a default moves the model to the next most common one: told to avoid generic fonts, it
converged on Space Grotesk ([Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)).
So "don't use X" is never enough. What works is a **positive, named commitment** in
`01_brief.md`:

1. The exact font(s), by name, with fallbacks.
2. The exact colour values, with roles.
3. One or two named references (a product, a publication, an object) and what to take from each.
4. What the product must **not** resemble, named, as a contrast to the reference, not as the
   only instruction.

Positive commitments (all Opinion, [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills);
no source shows they reliably produce better outcomes):

- One distinctive typeface, used decisively.
- One dominant colour with sharp accents, held in tokens; one colour budget for the whole UI.
- One orchestrated motion moment instead of scattered micro-interactions.
- A named aesthetic direction.
- Order of leverage: written direction with a reference, then type, then colour budget, then
  layout that follows the content instead of a card grid, then one motion moment. Decoration last.

## 3. Per surface

| Surface | Distinctiveness comes from | Never from |
| --- | --- | --- |
| Tools (web app, PWA, admin, dashboards) | Type, a colour budget, spacing rhythm, real data. Productive type scale. | Atmosphere: gradients, glows, glass, texture. |
| Marketing / landing | A point of view in the copy that could not be pasted onto a competitor; the real product shown working; one or two ownable visual choices applied consistently. Expressive type scale. | The current template (dark surface, blurred gradient mesh, monospace accent word, command-K pill, dot grid). |
| Phone screens | Same as tools. Hero tells do not apply. | Nothing was found for native mobile; treat as tools. |

Grade: Synthesis. Logo-swap test for marketing pages (Opinion, [Brainy Papers](https://brainy.ink/paper/why-every-saas-looks-the-same-2026)):
would a stranger notice if a competitor's logo replaced yours?

## 4. The tells catalogue and lint

Source of the list: a deterministic DOM/CSS scoring of Show HN landing pages. 22% of sites
triggered 4 or more patterns, 32% two or three, 46% none or one; about 5-10% false positives;
one pattern alone proves nothing; the result means "uninspired", not bad. The post is internally
inconsistent on sample size and pattern count and gives no per-pattern frequencies. Evidence
(one study), [Adrian Krebs](https://adriankrebs.ch/blog/design-slop/).

The *patterns* are from that study. The *detection methods and numeric cut-offs below are
Synthesis*: the study's exact detectors are not in our notes. Tune them per project if they
misfire, and record the change.

| ID | Tell | How to detect in the DOM (Synthesis) | Applies to |
| --- | --- | --- | --- |
| T1 | Inter for everything | Every text element's first resolved `font-family` is Inter. | all |
| T2 | Space Grotesk / Instrument Serif / Geist combo | Any of these is the first family of headings or body. | all |
| T3 | Serif-italic accent word in a sans hero | An `em`/`i`/`span` inside the `h1` with a serif family or `font-style: italic` differing from the `h1`. | marketing |
| T4 | Purple as the brand colour | The primary token, or the background of the main button, has hue about 250-310° with visible saturation. | all |
| T5 | Permanent dark mode with medium-grey body text | Page background is dark under both `prefers-color-scheme` emulations. | all |
| T6 | Low-contrast body text on dark | Body text fails check C4 on a dark background. (Also a fixed-rule failure.) | all |
| T7 | Gradients everywhere | Three or more elements with `linear-gradient`/`radial-gradient` in `background-image`, or any gradient text (`background-clip: text`). | all |
| T8 | Large coloured glows / coloured shadows | A `box-shadow` whose colour is not neutral (saturation above near-zero) or whose blur is 40px or more. | all |
| T9 | Centred hero in a generic sans | The `h1` and its paragraph have `text-align: center` and the family is a default sans (Inter, system-ui, Arial, Roboto, Geist). | marketing |
| T10 | Badge/pill above the headline | The element directly before the `h1` is short text with a pill radius and a background or border. | marketing |
| T11 | Coloured top or left border on cards | One border side at 2px or more in a non-neutral colour while the other sides are 0-1px. | all |
| T12 | Identical icon-topped feature cards | Three or more siblings with the same child structure: icon, heading, paragraph. | all |
| T13 | Numbered 1-2-3 steps | Three or more siblings whose first text is `1`/`2`/`3` or `01`/`02`/`03`. | marketing |
| T14 | Stat banner row | Three or more siblings each made of a large number and a short label. | marketing; a tell on a dashboard only if the numbers are not real data |
| T15 | Emoji as icons | Emoji code points inside `nav`, buttons, headings or card icons. | all |
| T16 | All-caps section labels | Short elements with `text-transform: uppercase` and added letter spacing sitting above headings, three or more times. | all |
| T17 | Stock component-library look | The radius, colour and font tokens equal the library's shipped defaults (compare the token file with the library's default theme). | all |
| T18 | Glassmorphism | Any `backdrop-filter: blur()` on a panel or card. | all |

Further tells from one design educator (Opinion, [The Fountain Institute](https://pages.thefountaininstitute.com/posts/7-tells-that-a-ui-is-ai-generated)),
used as stage 6 review questions, not in the count: five or more neon colours with no focus;
aurora glow behind the hero; cards nested in cards; a different accent per card; status dots
where a text label would say more.

### Thresholds

| Count of tells on a screen | Result |
| --- | --- |
| 0-1 | Pass. |
| 2-3 | Note them in `05_checks.md`; no action required. |
| **4 or more** | **Flag.** Fix until under 4, or (attended only) give the owner the list and let them accept it in writing. Unattended: fix. |

Rules for counting:

1. A tell that `01_brief.md` names as a deliberate purpose choice (for example "Inter, because
   this is a dense admin tool") does not count. This is the only exemption; record it.
2. Count only the tells that apply to the surface (last column).
3. The flag is not a fixed-rule failure, except where a tell is also one (T6, and T15 where
   an emoji is the only label).
4. Fixing means making the decision the tell stands in for (choose the font, set the colour
   budget, restructure the section around its content). Swapping one default for the next most
   common one is not a fix.

## 5. Limits

- Nearly everything except the Krebs study is opinion or vendor observation.
- Nothing measures whether distinctive design converts or performs better than template design.
- The catalogue is weighted towards marketing pages.
- A clean lint means "no known tells", not "good design". Fit is judged in stage 6 against the brief.
