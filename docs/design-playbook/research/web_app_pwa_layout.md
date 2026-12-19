# Layout and "where things go" for logged-in web apps and PWAs (desktop down to tablet)

Scope note: researched 2026-12-19. Covers logged-in product UIs on desktop and tablet widths. Phone-first layouts, marketing pages and admin tools belong to other researchers; overlaps are flagged where they occur. Source-quality note: several primary pages could not be read by the fetch tool (Material Design 3 site, Apple HIG sidebars page, Shopify Polaris layout page, which now redirects). Where that happened the claim is either sourced from an equivalent primary page (Android developer docs mirror the Material breakpoints) or moved to Gaps. Nothing below is cited to a page that was not actually read.

## 1. App shell patterns: sidebar vs top nav vs hybrid; header contents; account/settings/notifications; breadcrumbs

### Takeaway
On desktop and tablet-landscape widths, keep top-level navigation permanently visible (left sidebar or top bar); hiding it behind a hamburger measurably hurts discovery and speed. Well-regarded productivity apps (Linear) use an "inverted L" of sidebar plus header around the content, and breadcrumbs are only worth adding when the hierarchy is three or more levels deep.

### Cited Findings
- Hidden navigation on desktop was used in 27% of cases versus 48% for visible navigation and 50% for combined (some visible, some hidden) navigation. — [NN/G, Hamburger Menus and Hidden Navigation Hurt UX Metrics](https://www.nngroup.com/articles/hamburger-menus/)
- On desktop, hidden navigation made tasks at least 39% slower than visible or combo navigation, and people took roughly 5 to 7 seconds longer to first use the navigation (about 31 s versus 26 s visible and 23 s combo). — [NN/G, Hamburger Menus](https://www.nngroup.com/articles/hamburger-menus/)
- Hidden navigation cut content discoverability by more than 20% on both desktop and mobile, with the larger drop on desktop. Rated task difficulty (1 easy, 7 hard): visible 2.1, combo 2.3, hidden 2.6. — [NN/G, Hamburger Menus](https://www.nngroup.com/articles/hamburger-menus/)
- NN/G's explicit rule: do not use hidden navigation such as hamburger icons in desktop interfaces; show top-level options across the top or down the left side. On mobile, show links visibly when there are 4 or fewer; with more than 4, hiding some is an acceptable trade-off if supported by in-page links. — [NN/G, Hamburger Menus](https://www.nngroup.com/articles/hamburger-menus/)
- Linear's redesign treated the global chrome (sidebar, tabs, headers, panels) as an inverted L-shape wrapped around the main content view, and deliberately left the navigation structure unchanged because changing it would alter how users move through the app. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear aligned sidebar and tab labels, icons and buttons both vertically and horizontally, reduced visual noise, and increased the hierarchy and density of navigation elements. It tested condensed and spacious navigation configurations using Apple's platform conventions as reference. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear's shell is built so that previous/next buttons, history and tabs can be removed, letting the same layout serve both the desktop app and the browser. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear simplified view headers and grouped filter and display-option controls into additional (secondary) headers; side panels carry an item's meta properties. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear limited the chrome's colour to give a more neutral look, so content rather than the frame carries the visual weight. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Breadcrumbs suit deep hierarchies and help people who land on a deep page from outside. Skip them on flat sites (one or two levels) and on linear flows; for flat sites, clearly mark the current top-level section instead. — [NN/G, Breadcrumbs: 11 Design Guidelines](https://www.nngroup.com/articles/breadcrumbs/)
- Breadcrumbs supplement global and local navigation, never replace them. Place them at the top of the page just below global navigation. — [NN/G, Breadcrumbs](https://www.nngroup.com/articles/breadcrumbs/)
- Breadcrumbs show hierarchical location, not session history. Every item except the current page links to a real ancestor page; the current page is last, not a link, and visually distinct. Show one canonical path for pages reachable several ways. On desktop always show the full trail. — [NN/G, Breadcrumbs](https://www.nngroup.com/articles/breadcrumbs/)
- On small screens breadcrumbs must not wrap to several lines; shorten to the last level or two (for example a single link to the parent), and keep tap targets at least 1 cm by 1 cm. — [NN/G, Breadcrumbs](https://www.nngroup.com/articles/breadcrumbs/)
- In a PWA the document `<title>` is part of the window UI in standalone mode, so it should be updated on every route change in a client-side app. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)

### Inferences
- For a personal planner with roughly 4 to 8 top-level destinations (Today, Calendar, Tasks, Inbox, Settings), a persistent left sidebar is the evidence-backed default at tablet-landscape and wider; a top bar is fine for very few destinations. The NN/G data argues against collapsing to a hamburger at any width where the sidebar could fit.
- Linear's "secondary header" pattern implies a three-band page top: shell header (location and global actions), view header (title and primary action), then a filter/display row. Keeping filters out of the title row keeps the title row stable between views.
- A logged-in app with two levels (section, then item) does not need breadcrumbs; a highlighted sidebar item plus a page title does the same job. Add breadcrumbs only for nested structures such as project > list > task > subtask.
- Because breadcrumbs sit "just below global navigation", in a sidebar app that means the left end of the content header.

### Gaps
- Where account, settings and notifications go (top-right avatar menu versus bottom of the sidebar): no source read in this session states a rule with evidence. Common practice in Linear and Notion puts the workspace/account switcher at the top of the sidebar and help/settings at the bottom, but that is my recollection, not a cited finding.
- Material Design 3's navigation rail, navigation drawer and navigation bar guidance (destination counts, which component per width) could not be read; the M3 site returned no content to the fetch tool.
- Apple HIG's sidebar and split-view guidance could not be read (page returned only its title).
- Atlassian's navigation system guidance and Shopify Polaris's frame/top-bar guidance were not reached. Polaris's old layout page now redirects to a different documentation site.
- No quantitative study found comparing sidebar versus top navigation for logged-in apps specifically; the NN/G study compares visible versus hidden, not left versus top.

## 2. Page anatomy: titles, toolbars, action placement, list/detail, panels vs modals vs pages, dialogs, drawers, popovers, toasts

### Takeaway
Use a modal only for something that must be answered now (irreversible warnings, critical missing input, short focused tasks); use a side or supporting pane for item detail and metadata so the list stays in view, and a full page for anything long or multi-step. In dialogs, buttons sit bottom-right with the primary action furthest right; toasts are for short, non-critical confirmations and must not be the only route to the information.

### Cited Findings
- A modal dialog disables the main content until the user responds; a nonmodal one leaves the content usable. Modals interrupt workflow, add the extra goal of dismissing them, raise cognitive load, and can hide the background information needed to answer them. — [NN/G, Modal & Nonmodal Dialogs](https://www.nngroup.com/articles/modal-nonmodal-dialog/)
- Appropriate modal uses per NN/G: warnings that prevent irreversible errors (overwriting, losing unsaved work); requesting information the system needs to continue a user-started process; breaking a complex task into steps (with progress shown, and a full page instead if many steps); and a single simple question that saves significant later effort. — [NN/G, Modal & Nonmodal Dialogs](https://www.nngroup.com/articles/modal-nonmodal-dialog/)
- Avoid modals for nonessential or unrelated content, during high-stakes flows, and for complex decisions needing information the modal covers. Errors that are easy to fix in context belong on the page. — [NN/G, Modal & Nonmodal Dialogs](https://www.nngroup.com/articles/modal-nonmodal-dialog/)
- Nonmodal dialogs fit non-critical tasks and cases where people switch between tasks (for example composing a message while reading others). — [NN/G, Modal & Nonmodal Dialogs](https://www.nngroup.com/articles/modal-nonmodal-dialog/)
- Atlassian: use modals sparingly; not for complex interactions, large tables, multi-step flows that navigate inside the modal, or decisions needing information outside it. Never open a dialog from a dialog; one at a time. Avoid horizontal scrolling and minimise vertical scrolling inside. — [Atlassian Design System, Modal dialog usage](https://atlassian.design/components/modal-dialog/usage)
- Atlassian button rule: footer buttons go on the right, with the primary button to the right of the secondary. Do not place buttons on the left or centre of the footer. — [Atlassian Design System, Modal dialog usage](https://atlassian.design/components/modal-dialog/usage)
- Atlassian: the primary button label should echo the modal title (title "Select a template", button "Select"). A header close button is required; dismissal also via Esc, clicking outside, or a footer Cancel/Close. — [Atlassian Design System, Modal dialog usage](https://atlassian.design/components/modal-dialog/usage)
- Atlassian's alternatives to a modal: a popup for small amounts of information with controls; inline messages for important information or required actions within a task. — [Atlassian Design System, Modal dialog usage](https://atlassian.design/components/modal-dialog/usage)
- List-detail layout: two side-by-side panes, list and detail; selecting a list item updates the detail pane. Suited to any content that is a list of items each revealing more information (messaging, contacts, browsers of items). — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- Supporting-pane layout: primary area takes most of the window (about two thirds), a secondary pane holds content that only makes sense alongside the primary (comments on a document, tool palettes, settings for the thing being edited). — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- The distinction: detail-pane content is meaningful by itself (it could be its own page); supporting-pane content is meaningless without the primary content. — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- Linear puts an item's meta properties in a side panel next to the main content. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Carbon: inline notifications sit at the top of the primary content area or next to the item they concern (in forms, just above the submit/cancel buttons) and persist until dismissed or resolved. — [Carbon Design System, Notification usage](https://carbondesignsystem.com/components/notification/usage/)
- Carbon: toasts are non-modal, slide in at the top right, stack newest on top, are limited to two lines of text, and may auto-dismiss after about five seconds. Because they disappear, the information must be reachable another way. — [Carbon Design System, Notification usage](https://carbondesignsystem.com/components/notification/usage/)
- Carbon: a notification carries at most one action; an actionable toast must stay until dismissed; actionable notifications take focus and so interrupt keyboard and screen-reader users, so use them sparingly. — [Carbon Design System, Notification usage](https://carbondesignsystem.com/components/notification/usage/)
- web.dev suggests a snackbar shown for 4 to 7 seconds for temporary promotional UI and says not to show one over other temporary UI. — [web.dev, Patterns for promoting PWA installation](https://web.dev/articles/promote-install)

### Inferences
- Decision rule an agent can apply: (a) must be answered before anything else, or destroys data: modal dialog; (b) viewing or lightly editing one item from a list: side/detail pane, which becomes a full page at narrow widths; (c) settings or metadata for the thing on screen: supporting pane or popover; (d) long forms, multi-step flows, anything with its own sub-navigation: full page; (e) "it worked" confirmations: toast; (f) errors the user must fix: inline, next to the problem.
- For a planner: clicking an event or task should open a popover or side pane (context kept), with "open full" for long editing. Creating an event by dragging on the grid should produce an inline or popover quick-editor, not a blocking modal, since the calendar behind it is exactly the information needed to decide.
- Undo via toast is a better pattern than a confirmation modal for reversible deletes (NN/G reserves modals for irreversible errors; Google Calendar exposes undo as a first-class shortcut, see section 5). Keep modal confirmation for truly irreversible actions.
- Toast position differs between systems (Carbon: top right; Material convention: bottom). Pick one and keep it away from the primary action area; do not treat any single position as a standard.

### Gaps
- Destructive action placement and styling: the Atlassian page read does not cover it, and no other source with a stated rule was read. The widespread convention (destructive actions visually separated from the primary action, red styling, confirmation that names the object) is uncited here.
- Page-header anatomy (title left, primary action top-right, secondary actions in an overflow menu) is the Polaris and Atlassian convention as I recall it, but the Polaris page was unreachable, so it is not cited.
- Primary button order conflicts across platforms (Windows convention puts the affirmative button on the left of Cancel; Apple and Atlassian put it on the right). Only the Atlassian rule was verified in this session.
- No verified source on drawer versus modal versus popover size thresholds.

## 3. Scanning patterns (F-pattern, layer-cake, Z-pattern) and above-the-fold myths

### Takeaway
The F-pattern is what happens when a page gives the eye no structure; it is a symptom to design away, not a template to follow. Clear headings produce the much more effective layer-cake pattern. People do scroll, but attention is heavily top-weighted: about 57% of viewing time is above the fold and 74% within the first two screenfuls.

### Cited Findings
- NN/G identifies four text-scanning patterns: F-pattern, spotted, layer-cake and commitment. — [NN/G, Text Scanning Patterns: Eyetracking Evidence](https://www.nngroup.com/articles/text-scanning-patterns-eyetracking/)
- F-pattern arises when text lacks subheadings or bullets: people fixate on the tops of pages and the starts of lines. It is mirrored in right-to-left languages. Countermeasures: front-load key words, put the most important content top-left, and add subheadings and bullets. — [NN/G, Text Scanning Patterns](https://www.nngroup.com/articles/text-scanning-patterns-eyetracking/)
- Layer-cake pattern: eyes move across headings and subheadings, then read body text only under the relevant one. NN/G calls it the most effective way to scan. It requires meaningful headings that are visually distinct from body text and a clear hierarchy. — [NN/G, Text Scanning Patterns](https://www.nngroup.com/articles/text-scanning-patterns-eyetracking/)
- Spotted pattern: people fixate on things that stand out or match their task (links, bold, numbers, bullets). Supports descriptive link text and styling of key terms. — [NN/G, Text Scanning Patterns](https://www.nngroup.com/articles/text-scanning-patterns-eyetracking/)
- Viewing time above the fold was 57% in 2018, down from 80% in 2010. The first two screenfuls took 74% and the first three 81%. — [NN/G, Scrolling and Attention](https://www.nngroup.com/articles/scrolling-and-attention/)
- Within the first screen, the top half of the viewport received more than 65% of the viewing time. — [NN/G, Scrolling and Attention](https://www.nngroup.com/articles/scrolling-and-attention/)
- Study basis: more than 130,000 fixations from 120 participants on a 1920x1080 display. — [NN/G, Scrolling and Attention](https://www.nngroup.com/articles/scrolling-and-attention/)
- NN/G's recommendations: keep high-priority content and major calls to action near the top; avoid "false floors" (layouts that look finished at the fold) by showing cut-off content; test page length with real users. — [NN/G, Scrolling and Attention](https://www.nngroup.com/articles/scrolling-and-attention/)

### Inferences
- The "nobody scrolls" claim is a myth (attention above the fold fell from 80% to 57%), but so is "the fold no longer matters": more than half of attention still lands on the first screen. In an app, the first screen of each view should hold the thing the user came for plus the primary action.
- For dashboards and settings pages, design for layer-cake: distinct section headings, one topic per section, key value or label at the start of each row. Starts of lines and the top-left get the most fixations, so put labels and names on the left, secondary metadata to the right.
- These studies are of content pages and search results, not of logged-in application screens. Applying them to app UIs is an extrapolation; frequent users learn fixed positions, which makes consistency of placement at least as important as raw scanning order.

### Gaps
- Z-pattern: no primary eye-tracking source was found or read in this session. It is commonly described for sparse, image-led marketing pages, which is outside this scope; treat it as folk guidance rather than evidence.
- The NN/G scrolling article read here does not report left-versus-right attention share (a separate NN/G article on horizontal attention exists but was not read).
- No eye-tracking evidence found that is specific to dense product UIs such as calendars or task lists.

## 4. Responsive layout: breakpoints, container queries, navigation and table collapse, content priority

### Takeaway
Use window-size classes based on the app window's width, not the device: under 600, 600 to 839, 840 to 1199, 1200 to 1599, 1600 and up. Lay out the shell with media queries and make components adapt with container queries. Two panes side by side start at 840; below that, show list or detail, one at a time.

### Cited Findings
- Width size classes (in dp, equivalent to CSS px): compact under 600 (99.96% of phones in portrait); medium 600 to under 840 (93.73% of tablets in portrait); expanded 840 to under 1200 (97.22% of tablets in landscape); large 1200 to under 1600; extra-large 1600 and above (desktop displays). — [Android Developers, Use window size classes](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes)
- Height classes: compact under 480 (99.78% of phones in landscape), medium 480 to under 900, expanded 900 and above. Width usually matters more because vertical scrolling is universal, but check height where a wide-but-short window makes two panes impractical. — [Android Developers, Use window size classes](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes)
- Size classes are determined by the window available to the app, not the screen, and can change at any time (split screen, resizing, rotation, folding). They are explicitly not meant for "is this a tablet" logic. These classes map to Material Design's compact/medium/expanded breakpoints, with large and extra-large added for desktop. — [Android Developers, Use window size classes](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes)
- Suggested design order: starting from a compact layout, optimise for expanded width next, then decide what medium needs. — [Android Developers, Use window size classes](https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes)
- List-detail across sizes: expanded width shows both panes; medium and compact show one pane at a time, with back returning from detail to list. — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- State must survive resizing: if a two-pane window narrows, keep the detail visible and hide the list; if a detail-only window widens, show both with the matching list item selected; if a list-only window widens, show the list plus a placeholder detail pane. — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- Supporting pane across sizes: compact puts supporting content below the main content or in a bottom sheet; medium splits the space 50/50; expanded gives 70% to main and 30% to supporting. — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- Card grids: set a minimum item width (the example uses 180) and let the grid fit as many columns as the space allows, collapsing to a single column at compact width; full-width items such as section headers span all columns. — [Android Developers, Canonical layouts](https://developer.android.com/develop/ui/compose/layouts/adaptive/canonical-layouts)
- Container queries style an element according to its container's size instead of the viewport. Declare `container-type: inline-size` (or `size`) on the parent, then use `@container (width > 700px) { ... }`; containers can be named with `container-name` or the `container: name / type` shorthand. — [MDN, CSS container queries](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_containment/Container_queries)
- Container query units `cqw`, `cqh`, `cqi`, `cqb`, `cqmin`, `cqmax` are percentages of the query container and fall back to small-viewport units if there is no container. — [MDN, CSS container queries](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_containment/Container_queries)
- Division of labour: media queries for page-level layout (navigation, overall columns); container queries for reusable components that may sit in a wide main column or a narrow sidebar. — [MDN, CSS container queries](https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_containment/Container_queries)
- Desktop PWA windows are freely resizable down to very small sizes (around 200x100 px), so the layout must not assume a minimum desktop width. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Tables on narrow screens: keep column headers sticky on tables longer than one screen; freeze the left (row label) column when scrolling horizontally; signal horizontal scroll with arrows or a visibly cut-off column, not dots. — [NN/G, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)
- Tables: let users choose which columns or rows to show, or filter first; group related data with accordions; use the small-screen constraint to cut low-value columns for everyone. Rotation to landscape is a last resort. — [NN/G, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)

### Inferences
- A concrete shell mapping for a web app, combining the size classes with the NN/G navigation evidence: under 600 px bottom bar or condensed nav (phone researcher's territory); 600 to 839 icon-only rail or collapsible sidebar, single content pane; 840 to 1199 full sidebar plus content, with detail as an overlay pane or a 50/50 to 70/30 split; 1200 and up sidebar plus list plus detail (three columns) or content plus a persistent supporting pane. The pane rules are sourced; the specific navigation component per width is my mapping because the Material navigation pages were unreadable.
- Because a sidebar and a side panel both steal width from the content, a component in the main column can be narrower on a 1400 px desktop window than on an 800 px tablet. That is the practical reason to use container queries for cards, calendar cells, toolbars and tables rather than viewport breakpoints.
- Content priority when shrinking: drop the supporting pane first (to a sheet or toggle), then the list-plus-detail split (to one at a time), and keep navigation visible longest. This order follows from the canonical-layout rules plus the NN/G finding on hidden navigation.
- The resizing rules mean selection state belongs in the URL or app state, never in layout. An agent should model "selected item" independently of how many panes are showing.
- For a week calendar, the equivalent of column pruning is reducing the number of visible days (7, then 3 or 4, then 1) as width shrinks, rather than squeezing seven unreadable columns; this follows the table guidance on legible columns but is an inference.

### Gaps
- Material Design 3's own layout pages (margins, spacers, pane widths, recommended navigation per size class) were unreadable; the Android developer pages are a primary source for the same breakpoints but do not give margin or gutter values.
- No authoritative source read on a recommended maximum content width or line length for app pages.
- Browser support figures for container queries were not checked in this session; MDN documents a grid/flex plus media-query fallback, and my understanding is that size container queries have been supported in all major engines since 2023, but that is uncited.
- Tailwind/Bootstrap breakpoint conventions (640/768/1024/1280) were not researched; they differ from the Material classes and the two should not be mixed without a decision.

## 5. Calendar/scheduling and productivity app conventions; what makes them feel fast and clear

### Takeaway
The verified conventions are: single-key shortcuts for view switching, "today" and "create"; a `?` shortcut sheet; a command menu as a second way to do everything; undo instead of confirmation; and quiet, dense, aligned chrome that lets the content dominate. Evidence for specific layout details of Things, Fantastical and Notion Calendar was not obtained.

### Cited Findings
- Google Calendar single-key shortcuts: `d`/`1` day, `w`/`2` week, `m`/`3` month, `x`/`4` custom, `a`/`5` agenda (schedule); `t` today; `g` go to date; `j`/`n` next period; `c` create event; `e` event details; `/` focus search; `s` settings; Backspace/Delete to delete; `z` undo; Esc back to the grid; `?` shows the shortcut list. — [Google Calendar Help, Keyboard shortcuts](https://support.google.com/calendar/answer/37034)
- Google Calendar has a toggleable side panel (Tasks and Keep) with its own shortcut, i.e. a supporting pane beside the grid. — [Google Calendar Help, Keyboard shortcuts](https://support.google.com/calendar/answer/37034)
- Notion Calendar (formerly Cron): `?` opens a searchable list of all shortcuts; there are also system-wide shortcuts that work while the app is in the background (menu bar, join meeting), configurable in settings. — [Notion Help, Notion Calendar keyboard shortcuts](https://www.notion.com/help/notion-calendar-keyboard-shortcuts)
- Linear's redesign goals were less visual noise, tighter alignment, and more hierarchy and density in navigation, tested across list, board, timeline, split and fullscreen views and stress-tested on Inbox, Triage, My Issues, issue lists, projects, cycles, roadmap and search. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear generates themes from three variables (base colour, accent colour, contrast) in the LCH colour space instead of 98 separate variables; the contrast variable also yields high-contrast accessible themes. Text and neutral icons were made darker in light mode and lighter in dark mode. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear uses Inter Display for headings and regular Inter for other text. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear's inbox groups notifications by type and emphasises teammates' faces. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- Linear shipped the redesign behind a feature flag with an internal toggle to compare old and new, then private beta, then gradual rollout. — [Linear, How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)

### Inferences
- A planner should copy the Google Calendar letter scheme (`d`, `w`, `m`, `t`, `c`, `/`, `?`) rather than invent one: it is the most widely learned set and Notion Calendar's `?` sheet follows the same idea.
- "Feels clear" in these products comes from neutral chrome, strict alignment, one accent colour, and a stable frame in which only the content area changes between views. "Feels fast" comes mostly from the behaviours in section 7.
- A week view with a persistent left sidebar (mini-month, calendar list) and an optional right-hand pane for the selected event or tasks is the shared desktop layout of Google Calendar and Notion Calendar; the right pane is verified for Google Calendar only, the rest is from general familiarity.

### Gaps
- Things and Fantastical: no source was read. No verified claims about their layouts are included.
- Notion Calendar's specific key bindings, command menu contents, and context-panel layout: the help page only confirms the `?` sheet and system-wide shortcuts. A search result snippet (not a page read in full) from a Notion blog post said the calendar can be driven from a command menu and that `C` creates an event; treat as unverified.
- Linear's sidebar section order, "peek" preview and command menu behaviour: the Linear docs page fetched did not cover UI layout.
- Calendar-specific conventions such as drag to create, drag to resize, current-time line, all-day row, time-zone gutter, and overlap handling are near-universal but were not sourced in this session.

## 6. PWA-specific UX: installability, standalone mode, offline/sync states, notification prompts, app-like navigation, safe areas

### Takeaway
Use `display: standalone`, detect it with the `display-mode` media query, and provide your own back/navigation and titles because the browser's are gone. Never ask for install or notification permission on load: wait for a signal of intent and explain the benefit first. Show data state in plain words ("Saved on this device, will sync"), never by colour or icon alone.

### Cited Findings
Display and app feel:
- `standalone` is the recommended display mode for most apps. `fullscreen` is for immersive content and is Android-only. `minimal-ui` is not supported by Safari on iOS/iPadOS. `display_override` defines a fallback chain. Window Controls Overlay lets a desktop PWA draw into the title-bar area. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Use the `display-mode` media query to change the UI by mode, for example an install prompt only in the browser tab and a back button only in standalone. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Set `theme-color` (styles the desktop title bar and mobile status bar; plain opaque colours only; provide light and dark variants through the meta tag's media attribute) and a manifest background colour so the window is coloured before CSS loads. Set `accent-color` for form controls. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Support `prefers-color-scheme` and honour `prefers-reduced-motion` by reducing or removing transitions. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Disable `user-select` only on UI controls (buttons, menus, navigation); keep content text selectable. Use the system font stack for dialogs and messages so they match the OS. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- `overscroll-behavior-y: contain` on the body disables pull-to-refresh when the app has its own refresh or wants to prevent accidental reloads. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Safe areas: add `viewport-fit=cover` to the viewport meta tag, then pad with `env(safe-area-inset-top/right/bottom/left)` so critical content and controls stay clear of notches and rounded corners. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Icons should be platform-agnostic because each OS applies its own mask shape. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)

Install promotion:
- Only show custom install UI after the `beforeinstallprompt` event has fired. — [web.dev, Patterns for promoting PWA installation](https://web.dev/articles/promote-install)
- Good placements: in the header below other header items; low in the navigation menu; below the form on sign-in/sign-up pages; after a completed conversion, away from the next-step action; inside signed-in areas. — [web.dev, Patterns for promoting PWA installation](https://web.dev/articles/promote-install)
- Timing: wait for interest signals (repeat visits, sign-in, a completed task) before banners or snackbars; never on page load for new visitors; never inside a flow such as a multi-step form. — [web.dev, Patterns for promoting PWA installation](https://web.dev/articles/promote-install)
- After a dismissal, remember it and do not re-prompt unless the user's relationship with the product changes (for example they complete a higher-engagement action). Do not stack several promotions or block navigation. — [web.dev, Patterns for promoting PWA installation](https://web.dev/articles/promote-install)

Notification permission:
- Asking on page load is described as the worst practice. If the user blocks the prompt, the site cannot ask again; they must change it in browser settings. — [web.dev, Permission UX for push notifications](https://web.dev/articles/push-notifications-permissions-ux)
- Four patterns: (1) ask at a moment when the value is obvious; (2) double permission, a custom explanation dialog first and the real browser prompt only if the user agrees; (3) a settings panel where a toggle triggers the prompt; (4) a persistent passive toggle. Always explain the benefit before the browser prompt and how to turn notifications off. — [web.dev, Permission UX for push notifications](https://web.dev/articles/push-notifications-permissions-ux)
- This guidance is qualitative; the article contains no opt-in rate data. — [web.dev, Permission UX for push notifications](https://web.dev/articles/push-notifications-permissions-ux)
- On iOS and iPadOS (16.4 and later) web push works only for web apps added to the Home Screen, and the permission request must follow a direct user interaction such as tapping a subscribe button. — [WebKit, Web Push for Web Apps on iOS and iPadOS](https://webkit.org/blog/13878/web-push-for-web-apps-on-ios-and-ipados/) (seen via search result summary, page not read in full)

Offline and sync:
- Tell users the app's state and what they can still do; reassure them queued work will complete when the connection returns. Announce connection changes promptly with a toast/snackbar. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Avoid the bare word "offline" for general audiences; use action-based wording, used consistently. Distinguish "our service is down" from "you are disconnected". — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Do not signal state with colour alone or icon alone; pair icon, text and colour, and label every icon. Do not use an icon for status that could be read as a save or download action. Greying out the UI can be misread as features being disabled. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- When an action is taken without a connection, show that it was saved locally and will sync later, visibly different from the normal online confirmation. Queue actions and sync as soon as the connection returns. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Do not block the whole screen with a loading modal; let people keep working elsewhere. Use skeleton layouts or a labelled loader while content loads. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Show when data was last updated; disable only the features that genuinely need a connection; indicate on first load whether the app is ready to work without a connection. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Storage: Cache Storage for network resources, IndexedDB for structured user data; avoid Web Storage (synchronous, unavailable in service workers). All storage on an origin shares one quota. — [web.dev, Learn PWA: Offline data](https://web.dev/learn/pwa/offline-data)
- Call `navigator.storage.persist()` to ask that data not be evicted (Firefox asks the user; Chromium decides by heuristic, and being installed helps), and `navigator.storage.estimate()` to warn before storage fills. Users can still clear data, so handle missing data gracefully. — [web.dev, Learn PWA: Offline data](https://web.dev/learn/pwa/offline-data)

### Inferences
- For a personal planner PWA: put "Install app" and "Enable reminders" in Settings and offer each once in context (install after a few sessions; reminders at the moment the user first sets a reminder on a task or event, using the double-permission pattern). On iOS, the reminder prompt can only work after the app is on the Home Screen, so the order there must be install first, notifications second.
- A small, always-present sync indicator in the shell (text plus icon, for example "All changes saved" / "Saved on this device, syncing when connected") satisfies the web.dev guidance better than transient toasts alone, because toasts disappear.
- In standalone mode there is no browser back button, URL bar or reload, so every non-root view needs an in-app way back, and Esc/back-gesture behaviour must be defined. The `display-mode` query is the mechanism for showing these only when needed.
- Desktop standalone windows can be resized far smaller than a browser tab is typically used, which reinforces designing by window-size class.

### Gaps
- Conflict resolution UX (two devices editing the same item) is not covered by the web.dev guidance and was not researched.
- iOS specifics beyond web push basics (Declarative Web Push in Safari 18.4, the "Open as Web App" default reported for iOS 26, storage eviction rules) appeared only in vendor documentation and blog snippets; no Apple or WebKit page was read in full to confirm them.
- App-like transitions (View Transitions API, navigation animations) and their support status were not researched.
- Whether Chrome's install criteria or `beforeinstallprompt` behaviour changed during 2026 was not checked; the web.dev pattern article is long-standing guidance and may predate recent changes. Safari and Firefox do not fire `beforeinstallprompt` to my knowledge (uncited), so install UI there needs manual instructions.
- No data found on install-prompt or notification opt-in conversion rates.

## 7. Perceived performance: optimistic UI, keyboard shortcuts, command palettes

### Takeaway
Feedback within 0.1 s feels instant, so apply user changes to the screen immediately and sync in the background, with honest indication when something is only saved locally. A Cmd/Ctrl+K command palette that lists every command with its shortcut both speeds up experts and teaches shortcuts.

### Cited Findings
- Three response-time limits: 0.1 s feels instantaneous and needs no feedback beyond showing the result; 1 s keeps the user's flow of thought though the delay is noticed, and beyond it the system should show it is working; 10 s is the limit for holding attention, beyond which a percent-done indicator and a clear way to cancel are needed. — [NN/G, Response Times: The 3 Important Limits](https://www.nngroup.com/articles/response-times-3-important-limits/)
- Loading feedback (skeletons, labelled loaders) reduces repeated submissions and unnecessary refreshes; a full-screen blocking loader should be avoided. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Locally saved, not-yet-synced actions should be confirmed differently from fully synced ones. — [web.dev, Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Linear is widely described as applying edits to a local copy of the data first, re-rendering immediately, queuing the change as a transaction and syncing to the server afterwards, with other clients receiving small deltas. This comes from secondary technical breakdowns and conference talks, seen here only as search-result summaries; it was not confirmed against a Linear-authored page. — [performance.dev, What makes Linear feel instant](https://performance.dev/what-makes-linear-feel-instant); [InfoQ presentation on Linear's local-first sync engine](https://infoq.com/presentations/local-first-sync-engine)
- Command palette conventions reported by practitioners: Cmd+K (Mac) / Ctrl+K (Windows) as the trigger, shown in the UI so it is discoverable; the palette is the single place every command can be found; each command shows its shortcut so users learn it; useful before typing (recent items, common actions); arrows to move, Enter to run, Esc to close. Seen via search summary. — [Superhuman, How to build a remarkable command palette](https://blog.superhuman.com/how-to-build-a-remarkable-command-palette/)
- Cmd+K conflicts with "insert link" in many text editors; Superhuman rebinds it inside its editor. Seen via search summary. — [Superhuman, How to build a remarkable command palette](https://blog.superhuman.com/how-to-build-a-remarkable-command-palette/)
- Both Google Calendar and Notion Calendar expose the full shortcut list with `?`. — [Google Calendar Help](https://support.google.com/calendar/answer/37034); [Notion Help](https://www.notion.com/help/notion-calendar-keyboard-shortcuts)
- Google Calendar offers undo (`z`) for event actions. — [Google Calendar Help](https://support.google.com/calendar/answer/37034)

### Inferences
- Budget rule for an agent: any direct manipulation (check a task, drag an event, toggle a setting) must update the UI in under 100 ms, which in practice means optimistic local update, never waiting on the network. Show a spinner or skeleton only for operations expected to exceed about 1 s, and progress plus cancel beyond 10 s.
- Optimistic UI needs a defined failure path: revert the change and say so inline or in a toast with a retry. Combined with the offline guidance, "pending sync" should be a visible but calm state, not an error.
- Shortcut discoverability stack: tooltips showing the key on hover, shortcuts listed beside commands in the palette and menus, and a `?` sheet. Single-letter shortcuts must be disabled while focus is in a text field.
- In a planner with rich-text notes, Cmd+K will collide with link insertion; decide scope (palette globally, link inside the editor) up front.

### Gaps
- No controlled study found quantifying the effect of optimistic UI or command palettes on task time or satisfaction; the evidence is response-time theory plus practitioner reports.
- Linear's own engineering write-ups on its sync engine were not read; the description above is second-hand and one search result included a dissenting user comment that Linear's speed is less impressive in daily use.
- The Superhuman article and VS Code command-palette guidelines were surfaced by search but not fetched in full.
- Accessibility requirements for single-key shortcuts (WCAG 2.1.4 requires they can be turned off or remapped, to my knowledge) were not verified in this session. Google Calendar's help page does note that shortcuts must be enabled in settings.
