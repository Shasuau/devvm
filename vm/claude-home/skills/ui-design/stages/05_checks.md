# Stage 5: Checks (measured, no judgement)

**Reads:** `docs/design/04_screens.md` (screens, routes, how to reach each state), the token
file, `reference/fixed-rules.md`, `reference/ai-look.md` section 4. **Writes:**
`docs/design/05_checks.md` and the check script `docs/design/checks/run.cjs` (committed, so
the next session re-runs it instead of rewriting it). **Then:** failures go back to stage 4;
all clear goes on to stage 6.

No vision model and no opinion in this stage: only numbers read from the DOM and computed
styles. A check that was not run is recorded as `not run`, never as a pass.

## How to run

- App running on `localhost` (or a staging site through an approved `gk access` tunnel; never
  production). `NODE_PATH=~/.local/lib/devvm-browser/node_modules node docs/design/checks/run.cjs`
- Matrix: every screen × every built state × viewports **375×812, 768×1024, 1440×900**.
  Plus, per screen in its main state: **320 wide** (C2), **dark mode** (C21), **200% text** (C16).
- Take a full-page screenshot of every cell into `docs/design/shots/<screen>__<state>__<w>.png`
  (stage 6 needs them). Keep `shots/` out of git unless the project says otherwise.
- Force states with `page.route()` (delay, `abort()`, fulfil with `[]` or status 500),
  `context.setOffline(true)`, or the flags listed in `04_screens.md`.
- Dark mode: `browser.newContext({ colorScheme: "dark" })`. Reduced motion:
  `{ reducedMotion: "reduce" }`. Touch: `{ hasTouch: true, isMobile: true }` at 375 and 768.

## The checks

"Blocks" = a fixed-rule failure; the screen cannot be called done until it passes.

| ID | Check | Method (what to measure) | Pass | Rule | Blocks |
| --- | --- | --- | --- | --- | --- |
| C1 | Console and network | Listen to `console` (type `error`), `pageerror`, `requestfailed`, and responses with status ≥ 400 during load and one pass through the primary action. Ignore the failures you forced for a state. | none | basic | yes |
| C2 | Horizontal overflow | At 375 and 320 wide: `documentElement.scrollWidth - clientWidth`. List elements whose `getBoundingClientRect().right > innerWidth`. A table inside its own scroll container is fine. | 0 | F9 | yes |
| C3 | Target sizes | For each visible `a[href], button, input, select, textarea, summary, [role=button], [role=tab], [role=link], [tabindex]:not([tabindex="-1"])`: `min(width, height)` of its rect (use the `label` rect for checkboxes and radios). Skip links inside a line of prose. Also measure the gap to the nearest other target. | 375 and 768: ≥ 44 (blocks); < 48 or gap < 8: warn. 1440: ≥ 24 | F13 | yes |
| C4 | Contrast | For each element with its own text node: computed `color` against the effective background (walk up ancestors, compositing `background-color` alphas until opaque). Large = `font-size` ≥ 24px, or ≥ 18.66px with weight ≥ 700. Also: `border-color` of inputs and the focus ring colour against the adjacent background. A `background-image` in the chain: list as `manual` and check the screenshot pixel colours. | text ≥ 4.5, large ≥ 3, input borders / focus ring / meaningful icons ≥ 3 | F10, F11 | yes |
| C5 | Input text size | At 375: computed `font-size` of every `input, select, textarea`. | ≥ 16px | F14 | yes |
| C6 | Zoom allowed | `meta[name=viewport]` content has no `user-scalable=no` / `user-scalable=0`, and no `maximum-scale` below 2. | true | F15 | yes |
| C7 | Off-token values | Build the token sets: for every `--*` property declared in the stylesheets, resolve it (set it on a probe element as `width` or `color`, read the computed value). Then for every visible element compare computed `font-size`, `font-weight`, `font-family`, `line-height`, padding, margin, `row-gap`/`column-gap`, `border-radius`, `color`, `background-color`, `border-color`, `box-shadow` with the sets. Also count distinct values per property. Second, static: grep component source for raw `#hex`, `rgb(`, and `px` literals outside the token file. | every value is a token, a `calc()` of tokens, `0`, `auto`, transparent or inherited | F1, F7 | yes |
| C8 | Nested radius | For each element with radius `ri` > 0 (skip fully round: `ri` ≥ half its smaller side): find the nearest ancestor with radius `ro` > 0. `dx`, `dy` = offsets of the element's corner from the ancestor's corner (do this for each of the four corners). If the element sits in the corner (`dx` ≤ `ro` or `dy` ≤ `ro`): expected `max(0, ro − min(dx, dy))`. Otherwise only `ri ≤ ro`. | `ri` = expected (±0.5px); never `ri > ro` | F2 | yes |
| C9 | Sibling gaps and proximity | For each parent with ≥ 3 visible children laid out in one row or one column (group wrapped rows by line): gaps between consecutive rects. Then for nested groups: the gap between groups vs the gap inside them. A toolbar split left/right is two groups: wrap each side. | within a group: max − min ≤ 0.5px. Between groups > within. | F3, F4 | yes |
| C10 | Row control heights | For each row (children whose vertical centres overlap): rounded heights of `button, select, [role=button], input` (not checkbox/radio), including controls one wrapper deep. | one distinct height per row | F5 | yes |
| C11 | Alignment | For each column container: the set of children's `left` (numeric table cells: `right`). Flag pairs that differ by more than 0.5px and less than the smallest spacing token; list larger differences for stage 6. | no near-miss offsets | F6 | yes |
| C12 | Icon sizes | For each `svg, img[role=img], [data-icon]` inside a control or beside text: its box height vs the icon token for that text style; all icons in one row equal. | equal to token; equal in row | F8 | yes |
| C13 | Keyboard and focus | Press `Tab` through the page (count = number of targets from C3). After each: `document.activeElement` is a new, visible element; its focused style differs from unfocused (`outline-width` > 0 or a changed `box-shadow`/`border`); its rect is not fully covered by a `position: fixed/sticky` element; focus leaves every widget (no trap, except an open dialog, which must close on `Escape`). | all true | F16 | yes |
| C14 | Labels, names, live regions | Every `input, select, textarea` has a visible `<label for>` (or wraps in a label) whose rect is above or beside it; no field relies on `placeholder` alone. Every target from C3 has a non-empty accessible name (text, `aria-label`, `alt`). In error and success states an element with `role="alert"` / `role="status"` contains the message. | all true | F17, F20 | yes |
| C15 | Reduced motion | With `reducedMotion: "reduce"`: `document.getAnimations()` after load holds no running animation longer than a brief fade, and no element has an infinite animation without a pause control. | true | F19 | yes |
| C16 | 200% text | `document.documentElement.style.fontSize = "200%"` (the layout must use `rem`/`em` for this to mean anything; if text does not grow, that is the failure). Re-run C2 and look for clipped text: elements with `scrollHeight > clientHeight` and `overflow: hidden`. | no overflow, nothing clipped | F9 | yes |
| C17 | Navigation visible | At 1440: every top-level destination from `02_structure.md` is a visible link/button inside `nav`, without opening anything. At 375: the bottom bar's destinations are visible and each has a visible text label. | true | F22 | yes |
| C18 | Layout shift | `new PerformanceObserver(...).observe({ type: "layout-shift", buffered: true })`; sum `value` where `!hadRecentInput`, from navigation until the network is idle and the data has rendered. Also: every `img`/`iframe` has `width` and `height` or an `aspect-ratio`. | ≤ 0.1 | F27 | yes |
| C19 | State coverage | For each screen × state in the `02_structure.md` inventory: the state was forced, a screenshot exists, the screenshot is not blank (more than one colour; the expected copy is in the DOM), and the state shows what the F23 table requires (loading shows a skeleton or spinner and not the empty copy; error shows the cause and a fix, input kept; partial shows the loaded data plus retry). | every cell covered or `n/a` with a reason | F23, F24, F26 | yes |
| C20 | Generic-look lint | Run tells T1-T18 from `reference/ai-look.md` that apply to the surface. Do not count tells the brief names as deliberate. | < 4 tells. 2-3: note. | lint (Opinion) | flag at 4+: fix, or the owner accepts in writing |
| C21 | Dark mode | With `colorScheme: "dark"`: re-run C4 and C7. The page background must actually change if the brief has a dark mapping. | as C4, C7 | F10, F11 | yes |

Marketing pages also record LCP (`largest-contentful-paint` observer; default ≤ 2.5s) as a
default, not a block. INP cannot be measured in the lab: record `not measurable here`.

Optional: if the project already has `@axe-core/playwright`, run it and attach the result. It
adds to C4 and C14; it does not replace them, and a clean automated run does not mean the page
is accessible (automation finds roughly 30-57% of issues by volume).

## Helpers (run inside `page.evaluate`; tested on the VM's Chromium)

```js
const vis = el => { const r = el.getBoundingClientRect(), s = getComputedStyle(el);
  return r.width > 0 && r.height > 0 && s.visibility !== "hidden" && s.display !== "none"; };
const all = [...document.querySelectorAll("body *")].filter(vis);

// any CSS colour (hex, rgb, oklch) -> [r, g, b, a]
const cv = document.createElement("canvas").getContext("2d", { willReadFrequently: true });
const rgba = c => { cv.clearRect(0, 0, 1, 1); cv.fillStyle = c; cv.fillRect(0, 0, 1, 1);
  const d = cv.getImageData(0, 0, 1, 1).data; return [d[0], d[1], d[2], d[3] / 255]; };
const lum = ([r, g, b]) => { const f = v => { v /= 255;
  return v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4; };
  return 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b); };
const ratio = (a, b) => { const [x, y] = [lum(a), lum(b)].sort((p, q) => q - p);
  return (x + 0.05) / (y + 0.05); };

// C4: effective background, or null when an image/gradient is in the chain (manual)
const bgOf = el => { const stack = [];
  for (let e = el; e; e = e.parentElement) { const s = getComputedStyle(e);
    if (s.backgroundImage !== "none") return null;
    const c = rgba(s.backgroundColor); if (c[3] > 0) { stack.push(c); if (c[3] === 1) break; } }
  let base = [255, 255, 255];           // use the dark base colour when checking dark mode
  for (const c of stack.reverse()) base = base.map((v, i) => c[i] * c[3] + v * (1 - c[3]));
  return base; };

// C7: resolved token sets
const root = getComputedStyle(document.documentElement);
const probe = document.body.appendChild(document.createElement("div"));
const T = { len: new Set(["0px"]), col: new Set(["rgba(0, 0, 0, 0)"]), other: {} };
for (const sh of document.styleSheets) for (const rule of sh.cssRules)
  if (rule.style) for (const n of rule.style) if (n.startsWith("--")) {
    const v = root.getPropertyValue(n).trim();
    if (CSS.supports("color", v)) { probe.style.color = v; T.col.add(getComputedStyle(probe).color); }
    else if (CSS.supports("width", v)) { probe.style.width = v; T.len.add(getComputedStyle(probe).width); }
    else T.other[n] = v; }               // fonts, shadows, easings: compare as strings
probe.remove();

// C8: nested radius (top-left corner shown; repeat for the other three)
const rad = el => parseFloat(getComputedStyle(el).borderTopLeftRadius) || 0;
for (const el of all) { const ri = rad(el); if (!ri) continue;
  const er = el.getBoundingClientRect(); if (ri >= Math.min(er.width, er.height) / 2) continue;
  let p = el.parentElement; while (p && !rad(p)) p = p.parentElement; if (!p) continue;
  const pr = p.getBoundingClientRect(), ro = rad(p), dx = er.left - pr.left, dy = er.top - pr.top;
  const want = (dx > ro && dy > ro) ? null : Math.max(0, ro - Math.min(dx, dy));
  if (ri > ro || (want !== null && Math.abs(ri - want) > 0.5)) { /* record failure */ } }

// C9 + C10: sibling gaps and control heights per row
for (const p of all) { const kids = [...p.children].filter(vis); if (kids.length < 2) continue;
  const rs = kids.map(k => k.getBoundingClientRect()), mid = r => r.top + r.height / 2;
  const row = rs.every(r => Math.abs(mid(r) - mid(rs[0])) < rs[0].height / 2) && rs[1].left > rs[0].left;
  const gaps = rs.slice(1).map((r, i) => +(row ? r.left - rs[i].right : r.top - rs[i].bottom).toFixed(1));
  if (kids.length >= 3 && Math.max(...gaps) - Math.min(...gaps) > 0.5) { /* record F3 failure */ }
  if (row) { const hs = new Set(kids.filter(k => k.matches(
      "button,select,[role=button],input:not([type=checkbox]):not([type=radio])"))
      .map(k => Math.round(k.getBoundingClientRect().height)));
    if (hs.size > 1) { /* record F5 failure */ } } }

// C18: layout shift (returns a promise)
new Promise(res => { let v = 0;
  new PerformanceObserver(l => { for (const e of l.getEntries()) if (!e.hadRecentInput) v += e.value; })
    .observe({ type: "layout-shift", buffered: true });
  setTimeout(() => res(v), 3000); });
```

Record each failure with a selector path, the measured value and the expected value. The
script prints one JSON object per screen × state × viewport; paste the summary, not the dump.

Cut-offs with no source (the 0.5px tolerance, the near-miss band in C11, the C15 fade
allowance) are Synthesis: working values, tune and record if they misfire.

## `05_checks.md` template

```markdown
# Checks: <project>

Run: <date>, commit <sha>, script `docs/design/checks/run.cjs`, target `http://localhost:<port>`

## <Screen>
| Check | 375 | 768 | 1440 | 320 / dark / 200% | Result and measured values |
| --- | --- | --- | --- | --- | --- |
| C1 Console | pass | pass | pass | - | |
| C2 Overflow | | | | 320: | |
| ... | | | | | |
| C20 Lint | | | | | tells: T.., T.. (count n) |

States covered: loading ✔ empty-first ✔ empty-none ✔ error ✔ ... (screenshots in `shots/`)

### Open failures
| Check | Rule | Element | Measured | Expected | Blocks? |
| --- | --- | --- | --- | --- | --- |

### Not run
| Check | Why |
| --- | --- |

## Verdict
<n> blocking failures open | all fixed-rule checks pass (run of <date>)
```

## Done when

- [ ] Every check ran on every screen the work touched, or is listed under "Not run" with a reason.
- [ ] Zero blocking failures. (Otherwise: back to stage 4, fix, re-run the whole script.)
- [ ] The lint count is under 4, or the owner accepted the listed tells.
- [ ] The script and `05_checks.md` are committed with the screens.
