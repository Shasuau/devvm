# The AI-generated look, distinctive art direction, and how to evaluate and critique a design

Researched 2026-12-19. Labels used below: **[evidence]** = measured data or a formal standard; **[vendor]** = data or claims published by a company about its own product; **[opinion]** = practitioner essay or checklist, not measured; **[snippet]** = taken from a search-result summary only, the page itself was not read (lower confidence).

Pages that could not be read (HTTP 403/410): the UX Collective essay "AI design isn't ugly, it's fluent", the Level Up Coding piece on visual evaluation failure, and the Impeccable anti-patterns page. Nothing from them is cited as fact.

## What exactly makes a UI read as "AI-made" or "template", according to designers writing about it in 2024–2026?

### Takeaway
The tells are a small, repeatable set of defaults: Inter (or Space Grotesk/Geist) everywhere, purple/indigo gradients, a centered hero with a badge above the headline, rows of identical icon-topped cards, emoji as icons, glows and glassmorphism on dark backgrounds, and colour scattered without a budget. Writers agree these signal "nobody made a decision" rather than proving AI authorship, and the one measured study found 4+ of these patterns on about a fifth of recent Show HN landing pages.

### Cited Findings

**Catalog of tells**
- [evidence] A developer scored Show HN landing pages (post dated 20 April 2026) with Playwright and deterministic DOM/CSS checks, no screenshots and no LLM judgement. Patterns checked — fonts: Inter for everything (especially centered hero headlines), recurring combos Space Grotesk / Instrument Serif / Geist, a serif-italic accent word inside an Inter hero; colour: "VibeCode Purple", permanent dark mode with medium-grey body text, low-contrast body text on dark, gradients everywhere, large coloured glows and coloured box-shadows; layout: centered hero in a generic sans, badge/pill above the H1, coloured top or left borders on cards, identical icon-topped feature cards, numbered 1-2-3 steps, stat banner rows, emoji icons in sidebar/nav, all-caps headings and section labels; CSS: stock shadcn/ui, glassmorphism. — [Adrian Krebs, "Scoring Show HN submissions for AI design patterns"](https://adriankrebs.ch/blog/design-slop/)
- [evidence] Results of that study: 22% of sites (347) triggered 4+ patterns, 32% (508) triggered 2–3, 46% (735) triggered 0–1. Per-pattern frequencies are not published. The author estimates 5–10% false positives from manual QA, says one pattern alone does not mean AI-generated, and calls the result "uninspired" rather than bad. Note an internal inconsistency: the intro says about 1,400 pages, the results total 1,590; the post says 16 patterns but lists 18. — [Adrian Krebs](https://adriankrebs.ch/blog/design-slop/)
- [snippet] A Gigazine write-up of the same analysis reports emoji icons in sidebar/navigation on 3.8% of sites and repeats that the patterns do not prove AI generation. — [Gigazine, 23 Apr 2026](https://www.gigazine.net/gsc_news/en/20260423-design-slop)
- [opinion] Seven tells from a design educator: (1) neon palette — five or more neon colours on dark with none given focus; (2) dark-mode aurora/radial glow behind the hero; (3) emoji used as icons, backgrounds and nav items; (4) purple gradients on headings, buttons and backgrounds; (5) cards on cards — everything in a container, containers nested; (6) multicoloured side tabs — a different accent on each card, no system-wide colour budget; (7) status dots on everything, even where a text label would say more. — [Jeff Humble, The Fountain Institute, "7 Tells that a UI is AI-Generated"](https://pages.thefountaininstitute.com/posts/7-tells-that-a-ui-is-ai-generated) (page shows only "published 8 months ago", so roughly spring 2026)
- [vendor] Anthropic names the defaults its own models drift to: Inter, purple gradients on white, minimal animation, Roboto/Arial/system fonts, predictable layouts and cookie-cutter components. — [Anthropic, "Improving frontend design through Skills"](https://claude.com/blog/improving-frontend-design-through-skills)
- [snippet] Community ban lists add: centered-everything with stacked content, decorative gradients, stock-photo backgrounds, the "three cards" feature row, and glassmorphism described as a 2021–2022 trend that became a crutch. — [ux-skill "Anti AI slop ban list"](https://github.com/Laith0003/ux-skill/wiki/Anti-AI-slop-ban-list.md); [925 Studios, "AI Slop Fonts and Gradients"](https://www.925studios.co/blog/ai-slop-design-tells)

**Why models produce them**
- [vendor] "Distributional convergence": models predict from statistical patterns, and safe, inoffensive design choices dominate web training data, so unguided output samples from the high-probability centre. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [vendor] Banning a default just moves the model to the next most common one: told to avoid generic fonts, Claude converged on Space Grotesk instead. Anthropic's evidence here is qualitative (example screenshots, "we've found"), not a quantitative evaluation. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [opinion] Each tell has a local cause: neon-on-dark is over-represented in "modern UI" examples; emoji were learned from marketing copy as visual punctuation; purple-to-blue is the most common tech-marketing gradient; the "put it in a card" rule gets applied recursively with no sense of visual weight; each active state gets its own colour because there is no global colour budget. — [Jeff Humble](https://pages.thefountaininstitute.com/posts/7-tells-that-a-ui-is-ai-generated)
- [snippet, opinion] Stack defaults: Tailwind's indigo palette, Inter shipping as the shadcn/ui default and used across v0, Lovable and Claude Code output, plus vague briefs that leave every choice to the model. — [DEV, "Why every AI-built website looks the same"](https://dev.to/alanwest/why-every-ai-built-website-looks-the-same-blame-tailwinds-indigo-500-3h2p); [925 Studios](https://www.925studios.co/blog/ai-slop-design-tells)
- [snippet, speculation] A feedback loop — AI-built purple sites going live and re-entering training data — is suggested by some writers; no source offers evidence. — [AI Engineering Trend on Medium](https://ai-engineering-trend.medium.com/the-mystery-behind-ais-purple-problem-revealed-0234afdb292e)

### Inferences
- The tells cluster into four groups that make a usable scan order: type (one default sans, timid weight/size contrast), colour (purple/indigo, gradients, glows, colour with no budget), structure (centered hero + badge + two buttons, identical card rows, cards in cards, 1-2-3 steps, stat rows), and decoration standing in for content (emoji icons, status dots, glass, all-caps labels).
- Most tells are checkable in the DOM without a vision model (Krebs did exactly that), so a "slop lint" can be automated: computed font-family, hue of gradients, backdrop-filter, emoji code points inside nav/buttons, count of same-shape sibling cards, text-align on the hero.
- The common thread is absence of a decision. A tell is fine when chosen on purpose (Inter for a dense admin tool is defensible); it reads as generic when it co-occurs with several others. Krebs's 4+ threshold is a reasonable working cut-off.
- The catalogue is weighted toward marketing pages. Admin tools and mobile screens share the type, colour and card tells, but the hero-related ones do not apply.

### Gaps
- No per-pattern frequency data, and no study comparing known-AI against known-human sites; nearly everything except Krebs is opinion.
- "Filler copy" and "uniform rounded corners and shadows" were named in the brief; I found no readable source that treats them specifically, so they are not cited here. Treat them as plausible but unsourced.
- Found nothing specific to native mobile screens; all sources discuss web.
- No published Vercel/v0 guidance was read in this pass.

## Which practices reliably produce a distinctive, coherent visual identity rather than generic output?

### Takeaway
Sources converge on making a few committed decisions before any code — one distinctive typeface used hard, one dominant colour with a sharp accent, a named aesthetic direction — and encoding them as tokens. "Reliably" is not established: the support is vendor observation and practitioner opinion, with no controlled comparison.

### Cited Findings
- [vendor] Typography: avoid Inter, Roboto, Open Sans, Lato and system fonts; choose one distinctive font and use it decisively; pair for high contrast (display + mono, serif + geometric sans); use weight extremes (100/200 against 800/900, not 400 against 600) and size jumps of 3x or more rather than 1.5x. Examples offered: JetBrains Mono, Fira Code (code-like); Playfair Display, Crimson Pro (editorial); IBM Plex, Source Sans 3 (technical); Bricolage Grotesque, Newsreader (distinctive). — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [vendor] Colour: commit to one cohesive aesthetic, hold it in CSS variables, prefer a dominant colour with sharp accents over an evenly spread timid palette, and borrow from IDE themes or cultural aesthetics. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [vendor] Motion: one orchestrated moment (a page load with staggered reveals) does more than scattered micro-interactions; CSS-only where possible. Backgrounds: build atmosphere with layered gradients or patterns that fit the theme rather than a flat default. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [vendor] The font instruction alone appeared to lift other aspects of the output; Anthropic reports this without explaining it. The whole guidance fits in about 400 tokens and is meant to sit in a system prompt, skill or CLAUDE.md. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills); [Claude cookbook, "Prompting for frontend aesthetics"](https://platform.claude.com/cookbook/coding-prompting-for-frontend-aesthetics) (cookbook: snippet only)
- [vendor] Naming a concrete theme works: an RPG brief specifying fantasy palette, ornate borders, parchment texture and medieval serif headers produced a clearly themed result. — [Anthropic](https://claude.com/blog/improving-frontend-design-through-skills)
- [opinion, inferred by reversing the listed tells] One accent colour that dominates; plain background unless a glow has a job; real icon assets instead of emoji; gradients rare and purposeful; few containers and no nesting; one colour budget for the whole interface; a text label where it says more than a dot. The article lists tells, not fixes — these are the reversals. — [Jeff Humble](https://pages.thefountaininstitute.com/posts/7-tells-that-a-ui-is-ai-generated)
- [snippet, opinion] A vague brief is the root cause; specifying the choices up front is the fix. — [925 Studios](https://www.925studios.co/blog/ai-slop-design-tells)

### Inferences
- Order of leverage, reading across sources: (1) a written direction with a named reference, (2) type, (3) a colour budget, (4) layout that follows the content rather than a card grid, (5) one motion moment. Decoration comes last.
- Avoid-lists are not enough, because the model moves to the next default. Positive constraints work better: name the exact font, the exact hex values, the reference, and what the product must not resemble.
- "Distinctive" must stay subordinate to the job. Anthropic's guidance is tuned for landing pages and artifacts; applied literally to an admin tool (3x size jumps, atmospheric backgrounds, weight 100 text) it would hurt density and legibility. For tools, distinctiveness should come from type, colour budget, spacing rhythm and real data, not from atmosphere.
- Tokens are what make a direction coherent across screens: if the palette, type scale, radius and shadow are variables, every later screen inherits the decision instead of re-rolling a default.

### Gaps
- No readable source in this pass covered moodboards, reference collection, asymmetry, constraint or real-content-first as techniques, although the brief names them. They are standard designer practice but are unsourced here; another researcher's notes may cover them.
- No evidence that distinctive styling improves usability or conversion. All claims are about recognisability and perceived quality.
- No guidance found on applying this to native mobile within platform conventions (iOS HIG, Material).

## What structured critique/evaluation methods exist, and which can be turned into an objective checklist?

### Takeaway
Three complementary methods are well documented: heuristic evaluation against Nielsen's ten heuristics with 0–4 severity ratings, design critique tied to stated objectives, and standards-based checks (WCAG, Core Web Vitals). Only the third is truly objective; the first two become repeatable when scope, tasks, heuristics and severity scale are fixed in advance and findings are written as observations rather than taste.

### Cited Findings

**Heuristic evaluation**
- [evidence, method] The ten heuristics: visibility of system status; match between system and real world; user control and freedom; consistency and standards; error prevention; recognition rather than recall; flexibility and efficiency of use; aesthetic and minimalist design; help users recognise, diagnose and recover from errors; help and documentation. — [Jakob Nielsen, NN/g, 1994, last reviewed 30 Jan 2024](https://www.nngroup.com/articles/ten-usability-heuristics/)
- Procedure: narrow the scope by task, section, user group or device; three to five evaluators working independently, about 1–2 hours each; pass one walks the task as a user without judging, pass two looks for violations; log each issue under its heuristic with a recommendation; only then consolidate, cluster similar issues, and discuss which are most harmful. — [Kate Moran and Kelley Gordon, NN/g, 25 Jun 2023](https://www.nngroup.com/articles/how-to-conduct-a-heuristic-evaluation/)
- Limits: it does not replace user research; a heuristic violation is not automatically a problem and depends on context; heuristics are guidelines, but Nielsen warns against assuming your design is one of the rare exceptions. — [NN/g](https://www.nngroup.com/articles/how-to-conduct-a-heuristic-evaluation/)
- Severity scale: 0 not a problem; 1 cosmetic, fix if time allows; 2 minor, low priority; 3 major, high priority; 4 catastrophe, must fix before release. Severity combines frequency, impact, persistence, and separately market impact. One evaluator's ratings are too unreliable; the mean of three independent ratings is adequate for many purposes. — [Jakob Nielsen, NN/g](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/)

**Design critique**
- A critique analyses whether a design meets its objectives, in order to improve it; a design review instead checks it against heuristics or seeks approval. — [Sarah Gibbons, NN/g, 23 Oct 2016](https://www.nngroup.com/articles/design-critiques/)
- Three conditions: clear scope, agreed design objectives (without them feedback is subjective), and conversation rather than command. Roles: presenter, critiquer, facilitator, recorder. Formats: round robin, or a quota such as two strengths and one improvement to start discussion. — [NN/g](https://www.nngroup.com/articles/design-critiques/)
- Feedback should be reframed from opinion or directive into a question tied to the user's goal — for example "how does this layout help the user finish the task quickly?" in place of a reaction to the layout. Pitfalls: no agreed persona or objective, sessions too long, solving in the room, only negatives. — [NN/g](https://www.nngroup.com/articles/design-critiques/)

**Standards that give pass/fail numbers**
- [evidence, snippet-level but consistent across sources] WCAG text contrast: 4.5:1 for normal text and 3:1 for large text at AA (7:1 and 4.5:1 at AAA). Non-text contrast (1.4.11): 3:1 for UI components and graphical objects. Target size minimum (2.5.8, new at AA in WCAG 2.2): 24 by 24 CSS px, with exceptions for spacing, an equivalent control, and inline links; 44 by 44 at AAA. — [W3C, "What's New in WCAG 2.2"](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/); [WebAIM WCAG 2.2 checklist](https://webaim.org/standards/wcag/wcag22)
- [evidence] Core Web Vitals "good" targets: LCP 2.5 s or less, INP 200 ms or less, CLS 0.1 or less, judged at the 75th percentile of page loads, mobile and desktop separately. — [web.dev, "Web Vitals", updated 31 Oct 2024](https://web.dev/articles/vitals)

### Inferences
- A checklist splits cleanly in two. Objective, machine-checkable: contrast ratios, target sizes, CLS/LCP, no horizontal scroll at 320–375 px, no clipped or overlapping text, every interactive element has an accessible name, focus is visible, no console errors, tokens used instead of raw values. Judgement, scored on a rubric: hierarchy, one clear primary action per screen, consistency, copy quality, fit to the stated objective, absence of generic tells.
- For the judgement half, turn each heuristic into a yes/no question about the specific screen ("after tapping Save, does anything visibly change within a second?") and attach a 0–4 severity. That is the closest to objectivity the method allows.
- NN/g's requirement of independent evaluators maps directly onto agents: run several reviewers with no shared context and merge afterwards, rather than one reviewer who also wrote the code. The single-evaluator unreliability finding is a direct warning against a builder grading its own work once.
- A critique needs a stated objective to judge against, so a UI task should carry a one-paragraph brief (user, task, direction). Without it, neither a human nor an agent can say more than "looks fine".

### Gaps
- Did not read sources on other frameworks (Shneiderman's eight golden rules, Gerhardt-Powals, cognitive walkthrough, "I like / I wish / what if", NN/g's critique cheat sheet). They exist but are unsourced here.
- WCAG numbers come from search summaries of W3C and WebAIM pages, not a full read of the spec. The level of 2.4.13 Focus Appearance was reported inconsistently (AA in one source, AAA in another); verify against the W3C spec before using it.
- Found no published, validated rubric for visual or aesthetic quality with inter-rater reliability data.

## What automated tools and metrics catch real UX problems, and what do they miss?

### Takeaway
Automation reliably catches a defined subset: contrast, missing names and labels, layout shift, load performance, and pixel-level regressions. It cannot judge hierarchy, clarity, flow, copy or taste, and published coverage figures for accessibility (roughly 30–57%) are contested and partly vendor-sourced.

### Cited Findings

**Accessibility (axe, Lighthouse)**
- [vendor] Deque reports that its automated tests identified 57.38% of all issues by volume in its audit data, covering 16 of 50 WCAG 2.1 AA success criteria; adding its guided semi-automated tests raises this to 80.39%. Deque argues issue volume is a fairer measure than criteria count. axe-core deliberately avoids false positives, which limits how much it flags. — [Deque, coverage study](https://www.deque.com/blog/automated-testing-study-identifies-57-percent-of-digital-accessibility-issues); [Deque coverage report](https://www.deque.com/automated-accessibility-coverage-report/) (both from search summary)
- [opinion, practitioner] An accessibility tester on the W3C WAI list says the share caught varies from 0% to 100% by page, estimating up to about 50% or more on typical pages. A commonly repeated lower figure is about 30%. — [W3C WAI-IG list, 2021](https://lists.w3.org/Archives/Public/w3c-wai-ig/2021JulSep/0240.html); [DEV, "Your accessibility score is lying to you"](https://dev.to/chris_devto/your-accessibility-score-is-lying-to-you-5fh2) (both from search summary)
- [evidence] The Lighthouse accessibility score is a weighted average of pass/fail audits, weighted by axe's user-impact ratings (weights 3–10; button names, image alt, form labels and required ARIA attributes carry 10). There is no partial credit: one unnamed button fails the whole audit. Manual audits are excluded from the score. — [Chrome for Developers, Lighthouse accessibility scoring](https://developer.chrome.com/docs/lighthouse/accessibility/scoring)

**Performance and stability**
- [evidence] Lighthouse and DevTools measure in the lab. Lighthouse cannot measure INP because there is no user input and uses Total Blocking Time as a proxy. Lab data does not replace field data (CrUX, PageSpeed Insights, Search Console, or your own real-user monitoring). — [web.dev](https://web.dev/articles/vitals)

**Visual regression**
- [evidence] Playwright's `toHaveScreenshot` writes a baseline on first run (it retakes until two consecutive captures match), then compares later runs using pixelmatch. Baselines are named per browser and platform. Options include `threshold` (per-pixel colour tolerance, default 0.2), `maxDiffPixels`, and `stylePath` to hide volatile elements; update with `--update-snapshots`. Rendering varies with OS, version, settings and hardware, so baselines must be made and compared in the same environment. — [Playwright docs, "Visual comparisons"](https://playwright.dev/docs/test-snapshots)
- [vendor] Stabilise before capture: wait for fonts and images, hide carets and scrollbars. Capture the same fixed set of critical states on every PR and diff against a baseline from main. — [Argos, "Playwright MCP and Visual Testing", 27 Aug 2026, updated 1 Dec 2026](https://argos-ci.com/blog/playwright-mcp-visual-testing)

### Inferences
- What each tool is good for: axe/Lighthouse — contrast, names, labels, ARIA, landmarks; Lighthouse performance — LCP, CLS, TBT; Playwright screenshots — unintended change. None says whether a design is good; visual regression only says it is different from last time, so a bad baseline stays bad.
- A Lighthouse accessibility score of 100 means "no automated audit failed", not "accessible". Keyboard order, focus management, meaningful alt text, reading order and screen-reader sense need manual or scripted checks.
- Target size and overlap are easy to script from bounding boxes in Playwright even where the stock audits are thin, so an agent can add its own measured checks (every interactive element at least 24x24 px, no intersecting boxes, `scrollWidth` not greater than `clientWidth`).
- Screenshot baselines made on a developer machine will produce noise in CI. Either generate them in CI or keep them out of the gate.
- The 30–57% range should be quoted as a range with its sources, not as a single number.

### Gaps
- No independent, current (2025–2026) study of automated accessibility coverage was found; the 57% figure is Deque's own and dates from 2021.
- Lighthouse's docs page read here does not itself state that automation catches only a subset; that statement rests on the other sources.
- Did not verify the Playwright options `maxDiffPixelRatio`, `mask` and `animations`: the docs page read does not mention them (they are documented in the API reference, not checked here).
- Nothing found measuring how well automated checks predict real user-testing outcomes.

## How should an AI agent structure a self-review loop on screenshots (viewports, states, what to look for)?

### Takeaway
Render the real flow, capture a fixed matrix of viewports and states, check function from the DOM and console and appearance from screenshots, critique against a written brief and checklist, fix, and repeat for a small bounded number of rounds — then hand to a reviewer with fresh context and keep a CI visual baseline, because self-inspection only covers what the agent chose to look at.

### Cited Findings
- [opinion, practitioner guide] Loop: read the diff and write a short test plan (affected routes, flows, states); start the app; walk the whole changed flow and check the end result, not that the page loaded; use DOM or browser state for functional claims and screenshots for visual ones; check for new console errors and failed requests; fix the smallest cause and repeat; clean up only what you started; report routes, states, tests, and what was found and fixed. — [Timothy Ogbemudia, freeCodeCamp, 20 Oct 2026](https://www.freecodecamp.org/news/how-to-make-your-coding-agent-check-its-work-in-the-browser/)
- Viewports used in that guide: mobile 375x812 and desktop 1440x900. States: loading, empty, error, selected, disabled, modal open and close, filter and reset, persistence after reload, hover. — [freeCodeCamp](https://www.freecodecamp.org/news/how-to-make-your-coding-agent-check-its-work-in-the-browser/)
- What to look for: overlapping controls, clipped dialogs, badly wrapping text on mobile, a selected state that exists in data but is not shown, stale content after a filter, a failed request behind a UI that looks fine, and fallback content (placeholder cards for broken images) hiding a real failure. — [freeCodeCamp](https://www.freecodecamp.org/news/how-to-make-your-coding-agent-check-its-work-in-the-browser/)
- Pitfalls: passing tests do not replace looking; "page loaded successfully" is not a test of the change; do not bypass login or add test-only paths; report only errors the change introduced; a check must not pass on evidence that was already true before the change. A reviewer agent with no conversation history, given only the request and the diff, finds things the author misses (example: image URLs hardcoded to an old port). — [freeCodeCamp](https://www.freecodecamp.org/news/how-to-make-your-coding-agent-check-its-work-in-the-browser/)
- [vendor] Typical Playwright MCP loop: change the component, read the accessibility tree to confirm elements exist and are labelled, screenshot for spacing, colour and layout, read the console, fix, repeat. Accessibility snapshots are structured text — fast, deterministic, cheap — but blind to visual problems; screenshots show visual problems but are heavier and in ad-hoc use are not compared with anything. — [Argos](https://argos-ci.com/blog/playwright-mcp-visual-testing)
- [vendor] Three things self-inspection misses: time (it is one moment, nothing is recorded, later changes break it silently), coverage (the agent checks only what it thinks of — it may skip another page sharing the CSS, or mobile widths), and PR protection (no baseline, diff or approval record). Recommendation: agent loop during development plus CI visual regression at review, optionally with the agent reading the diffs and a person approving. — [Argos](https://argos-ci.com/blog/playwright-mcp-visual-testing)
- [snippet] Anthropic's course material describes implement, screenshot, compare against the mock, adjust, typically for two or three rounds. — [Anthropic Academy, "Give Claude a feedback loop"](https://academy.claude.com/courses/ai-native-sdlc-playbook/give-claude-a-feedback-loop)
- [evidence, research] ReLook (arXiv 2510.11498, Oct 2025; Tencent, Peking University, Nanjing University) trains a web-coding agent with a multimodal critic that scores three screenshots taken at different times. On ArtifactsBench-Lite the score rose from 21.59 without the visual reward to 24.89 with it, and to 27.88 with a "forced optimisation" rule that accepts a revision only if it strictly beats the best earlier score. The authors state that unit tests and linters cannot detect visual defects, and that the base model's quality degraded after 2–3 revision rounds while the trained model kept improving. Reward is zero if a required screenshot is invalid. In a 100-task human comparison ReLook was preferred 50, tied 30, lost 20. — [ReLook paper](https://huggingface.co/papers/2510.11498)
- [evidence] Deterministic DOM and computed-style checks can detect generic-design patterns at scale without any vision model. — [Adrian Krebs](https://adriankrebs.ch/blog/design-slop/)

### Inferences
A loop assembled from the above (synthesis, not from any single source):
1. **Before building:** write the brief (user, task, direction, tokens) and list the screens and states to capture. This is what the critique judges against.
2. **Capture matrix:** at least a small phone (about 375 wide) and a desktop (about 1440 wide); sources name only these two. Adding a 320 px floor, a tablet width, dark mode and a long-content/large-text case is a reasonable extension but is my suggestion, not sourced. For each: default, loading, empty, error, populated-with-realistic-long-data, plus focus/hover and open modals or menus. Use full-page captures and wait for fonts and images.
3. **Measured pass first (no vision):** console errors, failed requests, axe, horizontal overflow, target sizes, contrast, overlapping boxes, CLS, plus the slop lint (default font, purple gradient, emoji in nav, glass, identical card rows).
4. **Visual pass:** look at each screenshot against the brief and a fixed question list — hierarchy and one primary action, alignment and spacing rhythm, clipping and wrapping, consistency across screens, state visibility, whether it would be mistaken for a template. Record findings as observations with 0–4 severity.
5. **Fix and re-capture, bounded:** two or three rounds; keep a revision only if it is actually better than the last (ReLook's rule), and stop if a round makes things worse — the paper saw quality fall after 2–3 rounds in an untrained model.
6. **Independent review:** a second agent without the build context, given the brief and screenshots, mirroring NN/g's independent evaluators.
7. **Persist:** commit the capture script and, where rendering is stable, baselines in CI, so the check outlives the session.
- A blank, error or still-loading screenshot must count as a failure, not as "looks fine" (ReLook zeroes the reward for invalid screenshots; the freeCodeCamp guide warns about fallback content masking failure).
- Separate "is it broken" from "is it good". Screenshots plus DOM checks answer the first fairly well; the second needs the brief, the rubric and ideally a second reviewer.

### Gaps
- No independent benchmark of how accurately current vision models judge UI screenshots (what they miss: small misalignments, low contrast, subtle overflow). The one article on this failure mode could not be read. Agent self-review effectiveness is anecdotal apart from ReLook, which concerns a trained 7B-class model and may not transfer to frontier models.
- No source gives an evidence-based viewport list; the two widths cited are one author's choice.
- Nothing found on self-review for native mobile apps (simulators, device frames, safe areas) — all sources assume a browser.
- No evidence on the best number of iterations; "two or three" is practitioner convention.
