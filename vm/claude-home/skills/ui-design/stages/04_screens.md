# Stage 4: Screens

**Reads:** `docs/design/03_direction.md`, the token file, `02_structure.md` (for the screen you
are building: its breadboard, content priority and state inventory). **Writes:** the code and
`docs/design/04_screens.md`. **Then:** continue to stage 5 (no stop).

## Rules for every screen

1. **Tokens only** (F1). No raw colour, px, radius or font in a component. A missing value
   means going back to stage 3, not inventing one.
2. **Build every state** in the screen's inventory (F23), not just the full one. Make each
   state reachable in a check (a query flag, a mock, or route interception).
3. **One primary action** per screen, from the brief. One element gets the primary style.
4. **Hierarchy by ranking**: follow the content priority from stage 2. Emphasise with size,
   weight and space; at most about 3 text sizes per screen (D-scale-productive). If everything
   is emphasised, nothing is.
5. **Group with space first** (F3, F4, D-separate): equal gaps inside a group, a larger gap
   between groups, then tint, then border, then shadow only for things that float.
6. **Geometry** while you build: nested radius by `calc()` (F2), one height per row (F5), one
   left edge per column (F6), icon size from the token (F8).
7. **Native elements** (F21), visible labels above fields (F17), visible focus (F16).
8. **Mobile first**: build compact (< 600) first, then add panes as the window grows. Layout
   responds to the window (media queries for the shell, container queries for components).
9. **Copy**: short, scannable, in the user's words; buttons say the outcome. Errors say what
   happened and how to fix it (F26). No invented proof (F28).
10. Record each screen in `04_screens.md` as you finish it. "Built" is not "done": done needs
    stage 5.

## Per surface (key numbers; grades and sources in `reference/defaults.md`)

### Web app / PWA

- Shell: from 840px an always-visible sidebar or top bar, neutral in colour; content carries
  the weight. No hamburger on desktop (F22).
- Panes: list-detail side by side from 840px; one pane with navigation below it. The selected
  item lives in the URL or app state.
- Container choice: modal only for must-answer-now or irreversible; side pane to view or
  lightly edit one item; popover for settings of the thing on screen; full page for long or
  multi-step work; inline for errors. Modals never open modals. Dialog buttons right, primary
  furthest right.
- Speed: direct manipulation updates at once and syncs in the background (0.1s feels instant);
  unsynced changes look different from synced ones.
- Keyboard: `/` search, `?` shortcut list, Ctrl/Cmd+K palette; none on destructive actions.
- PWA: `display: standalone`; in-app back; a route-specific `<title>`; `viewport-fit=cover`
  with `env(safe-area-inset-*)` padding; no install or notification prompt on first load.
- Breadcrumbs only for deep hierarchies; otherwise mark the current section.

### Phone layout

- Content and its inline actions in the centre; navigation and secondary actions on the top
  and bottom edges; dangerous actions far from frequent ones.
- Bottom bar: labelled, 3-5 destinations, navigation only, always visible.
- Targets 48px (never under 44), 8px apart; the icon stays 24px inside the padded hit area.
  Larger at edges and corners.
- Primary action on the row or card it acts on; a sticky bottom button only if large (R8).
- Inputs: 16px text or more (F14); correct `type`, `inputmode`, `autocomplete`; not
  `type="number"` for codes; submit reachable with the keyboard open.
- Full height with `100dvh`/`100svh`, never `100vh`. Never disable zoom (F15).
- Bottom sheets: Back closes, visible close button, never stacked, short interactions.
- Swipe only for destructive row actions with undo; every gesture has a visible tap (F18).

### Marketing / landing page

- First screen: the core message and a low-commitment ask (R9). The full ask comes after proof.
- Order sections by the visitor's questions; there is no proven universal order. Headings
  carry the message (79% of people scan). No "false floor".
- Expressive type set; prose lines 50-75 characters.
- Show the real product working and real people; no decorative stock images.
- Proof must be real, specific and verifiable. None available: leave the slot out (F28).
- Performance: LCP ≤ 2.5s, CLS ≤ 0.1. The hero image is an `<img>` in the HTML with explicit
  width and height and high fetch priority, never lazy-loaded.
- Distinctiveness from the copy's point of view and one or two ownable visual choices, not
  from the current template (`reference/ai-look.md`).

### Admin: tables, dashboards, approval flows

- Tables: first column a human-readable identifier (not an ID); text left, numbers right with
  tabular figures, nothing centred; thin light rules in one direction; no zebra stripes, hover
  highlight (R4); header and first column freeze on overflow; active filters visible.
- Rows 40px, compact 32px, touch 48px. Up to two inline row actions, the rest in a visible
  overflow menu; selection raises a batch bar. Detail in a side pane, not a modal.
- Pagination, not infinite scroll, for logs and histories. Phones: lock the label column and
  cut a column off visibly.
- Dashboards: one screen, at a glance. Bars and lines only; at most five lines per chart;
  offer a table view. Neutral when healthy, colour on exceptions.
- Status: icon + shape + colour + text (F12); only when action is needed; at most five or six
  on screen.
- Destructive/approval: undo for reversible, confirm for irreversible (F25). Dialog title
  "Verb + Noun", names the resource and consequence, confirm label repeats the title; typed
  confirmation only for the rarest. Agent-proposed actions: no answer means abort; every
  decision is logged.
- Time: relative for recent events, absolute one hover/tap away, one stated time zone.

## `04_screens.md` template

```markdown
# Screens built: <project>

## <Screen name>  (route: `/...`, files: `...`)
- Serves top task: ...   Primary action: ...
- Status: built, not checked | checked <date>, see 05_checks.md | done
| State | Built? | How to reach it in a check |
| --- | --- | --- |
| Loading | yes | `?state=loading` / delayed route |
| Empty, first use | | |
| Empty, no results | | |
| Error, fixable | | |
| Error, not fixable | | |
| Success | | |
| Offline / stale | | |
| Partial | | |
- Breakpoints handled: compact / medium / expanded
- New tokens needed: none (or: went back to stage 3 for ...)
- Deviations and assumptions: ...
```
