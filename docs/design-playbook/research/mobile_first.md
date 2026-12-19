# Mobile-first screen design for phone-sized web apps and PWAs

Research date: 2026-12-19. Scope: phone screens, web apps / PWAs (not native). All findings are paraphrased.
Source-quality note: Apple HIG was read through Apple's own JSON data endpoint for each page (the HTML pages are script-rendered); the links below point to the normal HIG pages. The Material Design 3 site (m3.material.io) could not be read at all (script-rendered), so Material numbers come from Google's Android accessibility help and developer.android.com instead.

## 1. Thumb zones and reachability: where primary actions and navigation should go

### Takeaway
The popular "thumb zone" heat map (green bottom arc, red top corners) is disowned by its own originator: people change grip constantly and tap most accurately in the centre of the screen. Put primary content and its inline actions in the centre, navigation and secondary actions along the top and bottom edges, and make edge and corner targets bigger rather than assuming the bottom is always "easy".

### Cited Findings
- Hoober's 2013 field study logged 1,333 observations of people using phones in public; 780 of them were touching the screen. Among those: 49% one-handed, 36% cradled (two hands holding, one touching), 15% two-handed. — [UXmatters, "How Do Users Really Hold Mobile Devices?" (2013)](https://www.uxmatters.com/mt/archives/2013/02/how-do-users-really-hold-mobile-devices.php)
- In one-handed use the right thumb was used 67% of the time and the left 33%; when cradling, 72% used a thumb and 28% a finger; two-handed use was 90% portrait. — [UXmatters 2013](https://www.uxmatters.com/mt/archives/2013/02/how-do-users-really-hold-mobile-devices.php)
- Caveats of that study: public spaces only, largest device seen was a Galaxy Note 2, grips changed often so only the first seconds were logged, no demographics. In a later comment the author says the reach drawings in that article were over-assumed and should be ignored, and that people mostly touch the centre. — [UXmatters 2013](https://www.uxmatters.com/mt/archives/2013/02/how-do-users-really-hold-mobile-devices.php)
- Hoober's 2017 follow-up (based on the 1,300+ street observations, 651 more in schools, offices and homes, and a data set of over 120 million touch events) reports: about 75% of touches are made with a single thumb, but fewer than 50% of people hold the phone one-handed; 36% cradle; about 10% hold in one hand and tap with a finger of the other. People shift grips without noticing. — [UXmatters, "Design for Fingers, Touch, and People, Part 1" (2017)](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- The same article calls the widely shared thumb-sweep chart incorrect: it assumes a small phone in a fixed one-handed grip, while in reality the thumb pivots from the joint near the wrist and reach changes with how the fingers hold the device. Field data show top-corner controls such as Back are used heavily. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- People prefer to look at and touch the centre of the screen and scroll content to bring it there. Tap accuracy is best in the centre (targets can be as small as about 7 mm) and worst in corners (about 12 mm needed). Sizes are chosen to capture 95% of taps; misses never disappear. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- Hoober's layout recommendation: primary content in the centre (lists and grids fit this); secondary actions along top and bottom edges (tabs, compose/search buttons); tertiary functions behind a menu in a corner. Keep dangerous items far from other targets so a miss is harmless. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- "Edges are hard to hit": some screen areas are slower or less precise to touch. — [UXmatters, "Design for Fingers and Thumbs Instead of Touch" (2013)](https://uxmatters.com/mt/archives/2013/11/design-for-fingers-and-thumbs-instead-of-touch.php)
- Nielsen Norman Group repeats the point when discussing bottom sheets: the claim that bottom placement improves reachability is not reliably true, because the middle of the screen is the easiest area across grips. — [NN/g, "Bottom Sheets"](https://www.nngroup.com/articles/bottom-sheet/)
- A secondary summary of Hoober's heuristics (people look at and touch the centre; do not assume one universal grip) is given by Addy Osmani. — [addyosmani.com, "Modern Touch-Friendly Design"](https://addyosmani.com/blog/touch-friendly-design/)
- Apple HIG tells designers to keep primary elements near the top of the view when text is enlarged. — [Apple HIG, Typography](https://developer.apple.com/design/human-interface-guidelines/typography)

### Inferences
- Practical rule for an agent: the row or card the user is working on carries its own main action (centre of screen); app-level navigation sits in a bottom bar; page title, Back and overflow sit in a top bar; a screen-level primary button can be sticky at the bottom but must be large (corner/edge accuracy is worse, so use 48px+ height and full or near-full width).
- Do not design by a fixed "reach map". Design for grip changes: nothing critical should depend on one hand or one side, and never put destructive actions next to frequent ones near an edge.
- Because edge accuracy is lower, bottom-bar items and top-corner buttons should be at the large end of the target range (48px or more, 12 mm in corners is roughly 70+ CSS px on a typical phone, which in practice means generous padding around corner icons).

### Gaps
- No newer primary dataset than Hoober's 2013 to 2017 work was found in this run; I found no reliable large-sample grip or reach study on current 6.5 to 6.9 inch phones. The direction of the findings (centre preference, grip switching) is the best available evidence, not a 2026 measurement.
- The 7 mm / 12 mm figures come from the article text; the per-region figure for top and bottom edges is only in an image and could not be read.
- The Smashing Magazine "Thumb Zone" article and Luke Wroblewski's writing on one-handed use were found but not read; no claims are taken from them.

## 2. Touch target sizes and spacing: which standard to use

### Takeaway
Use 48 by 48 CSS px as the default touch target with at least 8 px between targets; never go below 44 px for anything important, and treat WCAG's 24 px as a legal floor, not a design goal. Visible icons can stay 24 px if padding extends the tappable area.

### Cited Findings
- WCAG 2.2 SC 2.5.8 Target Size (Minimum), Level AA: pointer targets must be at least 24 by 24 CSS px, unless an exception applies (enough spacing, an equivalent control elsewhere, inline links in text, unmodified browser controls, or size being essential). — [W3C, Understanding SC 2.5.8](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)
- Spacing exception: a smaller target passes if a 24 px diameter circle centred on it does not overlap another target or another small target's circle. — [W3C, Understanding SC 2.5.8](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)
- The W3C group chose 24 px because the rule covers mouse and stylus as well as touch; the touch research it reviewed pointed to larger sizes. It recommends aiming for SC 2.5.5 (Enhanced, 44 by 44 CSS px) for important controls. — [W3C, Understanding SC 2.5.8](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)
- Apple HIG: on iOS and iPadOS the default control size is 44 by 44 pt and the minimum is 28 by 28 pt. Spacing counts as much as size: about 12 pt of padding around controls that have a visible border/background, about 24 pt around controls without one. — [Apple HIG, Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- Google (Android accessibility guidance): touch targets at least 48 by 48 dp, about 9 mm physically; 7 to 10 mm is the recommended range; keep at least 8 dp between targets. The tappable area may be larger than the visible element, for example a 24 dp icon with padding to 48 dp. — [Android Accessibility Help](https://support.google.com/accessibility/android/answer/7101858)
- web.dev gives the same numbers for the web: about 48 CSS px targets (with a correct mobile viewport), about 8 px apart, grown with padding rather than larger glyphs; apply bigger padding inside `@media (any-pointer: coarse)` instead of guessing from viewport width. — [web.dev, "Accessible tap targets"](https://web.dev/articles/accessible-tap-targets)
- Hoober's measured accuracy: 7 mm works in the screen centre, about 12 mm is needed in corners. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- web.dev's form guidance suggests about 15 px of padding on inputs and buttons on mobile and about a finger's width of margin between fields. — [web.dev, "Sign-in form best practices"](https://web.dev/articles/sign-in-form-best-practices)
- Conflict to note: that web.dev article attributes "48x48 px" to Apple and "44x44 CSS px" to W3C; Apple's own HIG says 44 pt. — [web.dev](https://web.dev/articles/sign-in-form-best-practices); contradicted by [Apple HIG, Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)

### Inferences
- One pt (iOS) and one dp (Android) both map to one CSS px on a page with `width=device-width`, so the three standards can be compared directly: 24 (WCAG AA floor) < 44 (Apple default, WCAG AAA) < 48 (Google/web.dev).
- Recommended defaults for generated CSS: `min-height: 48px; min-width: 48px` on buttons, nav items, list rows and form controls; `gap: 8px` minimum between adjacent targets; 44 px allowed for dense secondary controls; 24 to 28 px only for genuinely minor controls that are also spaced so their 24 px circles do not overlap. Icon-only buttons: 24 px icon plus 12 px padding.
- Use larger targets (56 px or more) for edge and corner placements and for the primary bottom action, in line with Hoober's edge accuracy data.

### Gaps
- Material Design 3's own pages could not be read; the 48 dp / 8 dp figures are from Google's Android accessibility help and web.dev, which state the same guidance.
- Baymard's specific touch-size and spacing figures were not on the Baymard page that was read, so none are cited.

## 3. Mobile navigation patterns: bottom bar, hamburger, tabs, FAB, sheets, back

### Takeaway
Show the top 3 to 5 destinations in a labelled bottom navigation bar that stays visible; use a hamburger/"More" only for the overflow. Hidden-only navigation measurably hurts discovery and speed, though less on phones than on desktop. Sheets are for short, optional tasks, must close with Back and a visible X, and must not be stacked.

### Cited Findings
- NN/g quantitative study (179 participants, 6 live sites, phone and desktop): on mobile, people used hidden navigation in 57% of cases versus 86% for "combo" navigation (some links visible plus a menu). Hidden navigation cut content discoverability by more than 20% on both device types. — [NN/g, "Hamburger Menus and Hidden Navigation Hurt UX Metrics"](https://www.nngroup.com/articles/hamburger-menus/)
- Same study: on mobile, tasks were 15% slower with hidden navigation than with combo (desktop: at least 39% slower); perceived difficulty was 21% worse for hidden than visible navigation. Visible-only navigation was not tested on mobile. — [NN/g](https://www.nngroup.com/articles/hamburger-menus/)
- NN/g's mobile recommendation: with four or fewer top-level links, show them all; with more, hiding some is an acceptable trade-off, backed up by in-page links to important content. — [NN/g](https://www.nngroup.com/articles/hamburger-menus/)
- The study dates from December 2015. NN/g's follow-up work found most users do recognise the hamburger icon, so the cost comes from navigation being out of sight rather than from the icon being unknown. — [NN/g, hidden navigation methodology](https://www.nngroup.com/articles/hidden-navigation-methodology/); [NN/g, hamburger icon recognizability](https://www.nngroup.com/articles/hamburger-menu-icon-recognizability/) (both via search summary, not read in full)
- Hoober's counterpoint: the hamburger is not wrong in itself; in his tests every participant found a menu option within seconds. It fails when users must drill through it into subsections; tabs or a flatter structure work better there. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- Apple HIG, tab bars: use a tab bar only to move between sections, never for actions (actions go in a toolbar). Label every tab, ideally one word. Keep the bar visible while navigating within sections (only modals may cover it). Do not hide or disable a tab when its section is empty; explain the empty state instead. Avoid overflow into a "More" tab because hidden sections are harder to reach and notice; aim for five or fewer tabs. Use badges only for critical information. — [Apple HIG, Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars)
- Android/Material: use a bottom navigation bar for three to five destinations of equal importance, on compact (phone) windows, with destinations that stay the same across screens. In Material 3 Expressive, phone bars stack icon above label; side-by-side icon and label is for medium (tablet) widths. — [Android Developers, Navigation bar](https://developer.android.com/develop/ui/compose/components/navigation-bar)
- Bottom sheets (NN/g): a modal sheet blocks the page behind it (with a dimmed backdrop); a non-modal sheet lets the user keep using the background (for example a map). Use sheets for a few options or brief details. Do not use them for content that is always needed, for long or complex content, or as a replacement for a normal page-to-page flow. — [NN/g, "Bottom Sheets"](https://www.nngroup.com/articles/bottom-sheet/)
- Sheet rules from NN/g's testing: (1) the phone's Back button/gesture must close the sheet, because expanded sheets look like pages; (2) always include a visible Close (X) button, as the grab handle is easily missed and a downward swipe can open the system notification panel instead; (3) never stack sheets, since Back and X then do different things and users lose their place; (4) keep interactions short. An accidental downward swipe while scrolling in a sheet dismissed users' work in one tested app. — [NN/g, "Bottom Sheets"](https://www.nngroup.com/articles/bottom-sheet/)
- In an installed PWA (standalone mode) the browser's navigation UI is gone on mobile; web.dev advises adding your own Back button for standalone launches, detectable with `@media (display-mode: standalone)`. iOS does not support the `minimal-ui` mode that would supply one. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)

### Inferences
- Default phone shell: fixed bottom bar with 3 to 5 icon+label destinations, a top bar with title and an in-app Back button on sub-pages, and an overflow ("More") destination only when there are more than five sections. This follows both platform guides and the NN/g data.
- "Back closes the sheet" on the web means each sheet, dialog and full-screen overlay should push a history entry (or use a route), and closing it should pop that entry; otherwise Android's Back or iOS's edge swipe leaves the page or the app.
- Bottom-bar taps should switch section without piling up history entries, so that Back does not replay every tab the user visited.
- Because NN/g found sheets do not truly improve reach, choose a sheet for its meaning (temporary, optional, context kept visible), not for ergonomics.

### Gaps
- Floating action buttons: no source on FAB guidance or evidence was successfully read (the Material 3 site would not load), so there are no cited findings on FABs. Hoober's general advice to place action buttons such as compose/search along the bottom edge is the nearest sourced statement.
- Top tabs versus bottom bar: no head-to-head evidence was found in this run.
- NN/g's study is from 2015; no newer quantitative replication was found.
- NN/g's article on finding navigation on mobile ([link](https://www.nngroup.com/articles/find-navigation-mobile-even-hamburger/)) was located but not read.

## 4. Gestures: swipe actions, pull to refresh, discoverability, fallbacks

### Takeaway
Gestures are invisible, so they may only ever be shortcuts: every swipe, long-press or pull needs a visible, tappable equivalent. Reserve row swipes for delete/remove with undo or a confirm step, and keep them away from the screen edges that the system uses for Back.

### Cited Findings
- NN/g on swipe-to-reveal actions on list rows: there is no visible cue, support differs between apps so people cannot predict it, and even experienced users forget it. — [NN/g, "Contextual Swipe"](https://www.nngroup.com/articles/contextual-swipe/)
- NN/g recommendations: limit row swipes to destructive actions (delete, remove); do not hide key actions behind a swipe; keep the meaning of a swipe the same everywhere in the app (no state-dependent meanings); keep the item's content visible while the actions are revealed. — [NN/g, "Contextual Swipe"](https://www.nngroup.com/articles/contextual-swipe/)
- Horizontal swipes clash with system gestures (iOS back navigation, Android side menus), which causes accidental triggers. — [NN/g, "Contextual Swipe"](https://www.nngroup.com/articles/contextual-swipe/)
- Swipes fire by accident, so destructive swipes need either a second tap to confirm or a clearly visible Undo; for frequent repeated actions, Undo is preferred to confirmation. — [NN/g, "Contextual Swipe"](https://www.nngroup.com/articles/contextual-swipe/)
- Apple HIG: use the simplest possible gesture for frequent actions, avoid custom multi-finger gestures, and offer an on-screen equivalent, for example a button as well as swipe-to-dismiss, so that people using assistive technology can do the same thing. — [Apple HIG, Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- Chrome on Android applies its own pull-to-refresh, including in installed PWAs. It can be switched off with `overscroll-behavior-y: contain` on `body`; web.dev suggests doing so only if you provide your own refresh gesture or need to prevent accidental reloads. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- `overscroll-behavior`: `contain` stops a scroll from passing to the page behind (bounce may remain); `none` stops both. Setting it on an overlay prevents the background from scrolling when a sheet or dialog reaches its end. — [MDN, overscroll-behavior](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/overscroll-behavior)
- Pull-to-refresh spread by convention across list apps; the original app previously had a visible refresh button at the top of the list. — [Wikipedia, Pull-to-refresh](https://en.wikipedia.org/wiki/Pull-to-refresh)

### Inferences
- Fallback table for an agent: swipe row to delete -> also a delete item in the row's menu or detail page; pull to refresh -> also a refresh button or automatic refresh; swipe between tabs -> tabs are tappable; swipe down to close sheet -> X button and Back; long-press -> visible "more" (three dots) button.
- Custom horizontal swipes should start away from the left and right screen edges (the system Back gesture areas) and should not be used on screens with horizontal carousels.
- If a custom pull-to-refresh is built, disable the browser's with `overscroll-behavior-y: contain`; if not, leave the browser default in place on Android and remember that iOS standalone PWAs have no built-in one, so a visible refresh control is needed there.

### Gaps
- No NN/g or other study specifically measuring pull-to-refresh discoverability was found.
- MDN's page currently labels `overscroll-behavior` "limited availability" (not Baseline); the compatibility table was not readable, so exact browser gaps are unverified. Test on iOS Safari before relying on it.
- The statement that iOS standalone PWAs lack built-in pull-to-refresh is from my own knowledge, not a fetched source.

## 5. Mobile input: keyboards, autocomplete, zoom on focus, pickers, one-handed forms

### Takeaway
Pick the right `type`, `inputmode` and `autocomplete` for every field so the phone shows the right keyboard and fills the value itself; keep input text at 16 px or more to stop iOS zooming; put the few required fields and the submit button at the top so the keyboard does not cover them.

### Cited Findings
- `inputmode` values and keyboards: `none` (no keyboard), `text` (default), `decimal` (digits plus locale decimal separator), `numeric` (digits 0 to 9), `tel` (phone keypad with * and #), `search` (return key may read "Search"), `email` (has @), `url` (prominent /). It is only a hint, does no validation, and whether a minus key appears varies. Supported across browsers since December 2021. — [MDN, inputmode](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Global_attributes/inputmode)
- When a field truly is an email, phone number, URL or search, use the matching `type` (`email`, `tel`, `url`, `search`) rather than only `inputmode`. — [MDN, inputmode](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Global_attributes/inputmode)
- Use `inputmode="numeric"` for PINs and codes; avoid `type="number"` for IDs and account numbers because it adds stepper arrows. — [web.dev, "Sign-in form best practices"](https://web.dev/articles/sign-in-form-best-practices)
- Autocomplete for sign-in: `autocomplete="username"` on the email/username field (even with `type="email"`), `current-password` for sign-in, `new-password` for sign-up or change; add `required`. — [web.dev](https://web.dev/articles/sign-in-form-best-practices)
- Provide a show-password toggle as `<button type="button">` with an accessible label, so people can check their typing on a small keyboard. — [web.dev](https://web.dev/articles/sign-in-form-best-practices)
- To keep the on-screen keyboard from hiding the submit button, show only the essential fields and the button at the top of the page, consider splitting into two steps (email, then password), and test on real devices, since the outcome differs by phone size. — [web.dev](https://web.dev/articles/sign-in-form-best-practices)
- web.dev's sizing advice for form text: 16 px can be hard to read on Chrome for Android; it suggests around 20 px on mobile, about 15 px padding on fields, and input borders of `#ccc` or darker on white. — [web.dev](https://web.dev/articles/sign-in-form-best-practices)
- iOS Safari zooms the page when a focused field's rendered font size is under 16 px; setting 16 px or more prevents it, and pinch zoom keeps working. — [CSS-Tricks, "16px or Larger Text Prevents iOS Form Zoom"](https://css-tricks.com/?p=339455); [Rick Strahl's Weblog](https://weblog.west-wind.com/posts/2023/Apr/17/Preventing-iOS-Textbox-Auto-Zooming-and-ViewPort-Sizing) (both developer write-ups seen via search summary, not Apple documentation)
- Do not "fix" the zoom by disabling zoom: `user-scalable=no` stops people with low vision reading the page; WCAG requires at least 2x scaling and MDN recommends allowing 5x. iOS 10 and later ignore `user-scalable`, `maximum-scale` and `minimum-scale` by default anyway. — [MDN, viewport meta element](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element)
- Baymard's mobile e-commerce benchmark (150+ sites): 93% do not adapt validation error messages to the actual mistake (generic messages turn small slips into roadblocks); it recommends 4 to 7 specific messages for complex fields such as card number, phone, email and password. 54% lack an address validator, and typing errors are more common on small touch keyboards. — [Baymard, mobile UX benchmark](https://baymard.com/blog/mobile-ux-ecommerce)
- That Baymard page gives inconsistent percentages for the same items in its related-articles list (for example 98% vs 93% for adaptive error messages), so treat the exact figures as approximate. — [Baymard](https://baymard.com/blog/mobile-ux-ecommerce)

### Inferences
- Field cheat sheet (combining the sources above): email -> `type="email" autocomplete="email"` (or `username` at sign-in); phone -> `type="tel" autocomplete="tel"`; one-time code -> `inputmode="numeric" autocomplete="one-time-code"`; money/decimal -> `inputmode="decimal"`; whole numbers that are not quantities (PIN, ZIP, card) -> `type="text" inputmode="numeric"`; search -> `type="search"`.
- Set `font-size: max(16px, 1rem)` on `input, select, textarea` globally; this avoids the iOS zoom without touching the viewport tag.
- One-handed forms: single column, full-width fields at least 48 px tall, label above the field (stays visible with the keyboard open), fewest fields possible, prefer taps (chips, segmented choices, native pickers) over typing, and a full-width submit button directly below the last field rather than pinned under the keyboard.

### Gaps
- Date and time pickers: no source was read. Common practice (native `<input type="date">` / `type="time"` to get the platform picker; separate text fields for well-known dates like birthdays) is not sourced here.
- `enterkeyhint`, `autocapitalize`, `autocorrect`, and the full list of `autocomplete` tokens (including `one-time-code`) were not covered by the pages read; the cheat sheet entries using them are from my own knowledge.
- No Apple or WebKit primary documentation was found for the 16 px zoom threshold; it is well attested by developers only.
- Baymard's keyboard-specific statistics (sites failing to show numeric keyboards or disable autocorrect) were not on the page read.

## 6. Viewport issues: safe areas, dynamic viewport units, virtual keyboard, sticky elements, scrolling

### Takeaway
Use `viewport-fit=cover` plus `env(safe-area-inset-*)` padding on anything fixed to an edge, size full-height layouts with `100dvh` (or `100svh` when it must never be covered) instead of `100vh`, and remember that the on-screen keyboard does not shrink the layout by default, so fixed bottom bars can end up hidden behind it.

### Cited Findings
- Recommended viewport tag is `<meta name="viewport" content="width=device-width">`; add `initial-scale=1` if overflow causes shrinking, and avoid horizontal overflow altogether. — [MDN, viewport meta element](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element)
- `viewport-fit=cover` makes the page fill the whole display (under notches and rounded corners); MDN strongly recommends pairing it with safe-area inset variables. — [MDN, viewport meta element](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element)
- `env(safe-area-inset-top|right|bottom|left)` give the distance to keep clear on each edge; they are 0 on plain rectangular viewports. `env()` accepts a fallback as second argument and has been available across browsers since January 2020. Example for a bottom bar: `padding-bottom: calc(1em + env(safe-area-inset-bottom))`. — [MDN, env()](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/env)
- For PWAs, web.dev gives the same recipe: add `viewport-fit=cover`, then use the safe-area variables to keep controls clear of notches and rounded corners. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Viewport units: `svh` assumes browser toolbars are showing (smallest), `lvh` assumes they are hidden (largest), `dvh` follows the current state. The old `100vh` overflows when toolbars are visible, which is why these exist. Supported from Chrome/Edge 108, Firefox 101, Safari 15.4. — [web.dev, "The large, small, and dynamic viewport units"](https://web.dev/blog/viewport-units)
- Caveats: `dvh` values are not updated at 60 fps while toolbars slide (browsers throttle or delay updates), so content sized with it can jump; the on-screen keyboard is not counted as browser UI and does not change any viewport unit by default; no viewport unit accounts for scrollbars. — [web.dev](https://web.dev/blog/viewport-units)
- Keyboard behaviour can be chosen with the viewport tag's `interactive-widget`: `resizes-visual` (default; only the visual viewport shrinks, layout untouched), `resizes-content` (layout viewport shrinks, so layout and viewport units adapt), `overlays-content` (nothing resizes). — [MDN, viewport meta element](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element)
- CSS also defines `env(keyboard-inset-*)` variables (top, right, bottom, left, width, height) for the keyboard's position and size, coming from the VirtualKeyboard API. — [MDN, env()](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/env)
- `overscroll-behavior: contain` or `none` on a sheet, dialog or overlay stops the page behind from scrolling when the overlay reaches its scroll end; `none` on the page's scroll container also removes bounce and browser pull-to-refresh. — [MDN, overscroll-behavior](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/overscroll-behavior)
- Other PWA shell details from web.dev: set `user-select: none` only on controls (never on content), use the system font stack, set `theme-color` (plain colours only) to tint the status bar, and respect `prefers-color-scheme` and `prefers-reduced-motion`. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)

### Inferences
- Shell recipe: `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">`; app container `min-height: 100dvh` with a `100vh` declaration before it as fallback; top bar `padding-top: env(safe-area-inset-top)`; bottom bar `padding-bottom: env(safe-area-inset-bottom)`; left/right insets for landscape; scrolling content gets bottom padding equal to the bottom bar height plus the inset so the last item is not hidden.
- Use `svh` for things that must fit on first paint without being cut off (hero panel, login card) and `dvh` for the app frame; avoid animating or doing heavy layout off `dvh` because of the jumpy updates.
- Since the default keyboard behaviour leaves layout untouched, a `position: fixed; bottom: 0` action bar will sit behind the keyboard. Safer pattern: keep the submit button in normal flow right after the fields, and hide the bottom navigation while a text field is focused.

### Gaps
- Browser support for `interactive-widget`, `env(keyboard-inset-*)` and the VirtualKeyboard API could not be confirmed from the pages read (compatibility tables did not load). My understanding is that these are Chromium-only and not available in iOS Safari, where the `visualViewport` JavaScript API is the usual workaround; this is unverified here and should be checked before use.
- No source was read on scroll performance specifics (passive listeners, `content-visibility`, avoiding scroll-linked JavaScript, `position: sticky` quirks inside overflow containers). These are gaps, not findings.
- MDN flags `overscroll-behavior` as limited availability; exact gaps unverified.

## 7. Platform conventions (iOS vs Android) in one PWA, and mobile typography

### Takeaway
A single PWA should follow what both platforms agree on (labelled bottom navigation with 3 to 5 items, 44 to 48 px targets, system font, working Back) and adapt only where they differ: Android has a system Back that must always do something sensible, iOS standalone has none so the app must draw its own. Body text should be 16 to 17 px with nothing under 11 to 12 px, and layouts must survive enlarged text.

### Cited Findings
- Both platforms use a bottom bar for top-level sections: Apple tab bar (navigation only, labelled, five or fewer by default, always visible) and Material navigation bar (three to five equal destinations on phones). — [Apple HIG, Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars); [Android Developers, Navigation bar](https://developer.android.com/develop/ui/compose/components/navigation-bar)
- Target sizes are close: 44 pt default on iOS, 48 dp on Android. — [Apple HIG, Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility); [Android Accessibility Help](https://support.google.com/accessibility/android/answer/7101858)
- PWA display modes differ by platform: `fullscreen` works only on Android; `minimal-ui` (which adds a small bar with back control) works on Android and desktop but not on iOS; `standalone` is the common choice and removes browser navigation on mobile, so an in-app Back button is advised. Detect with `@media (display-mode: standalone)`. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Chrome on Android gives installed PWAs pull-to-refresh by default. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- Users on both platforms expect the system Back action to close sheets and overlays. — [NN/g, "Bottom Sheets"](https://www.nngroup.com/articles/bottom-sheet/)
- Horizontal edge swipes belong to the system: back navigation on iOS, side menus on Android. — [NN/g, "Contextual Swipe"](https://www.nngroup.com/articles/contextual-swipe/)
- Use the platform's own font so the app feels native on each: `font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", system-ui, Roboto, ..., sans-serif`. Icons should be platform-neutral because each OS masks them into its own shape. — [web.dev, Learn PWA: App design](https://web.dev/learn/pwa/app-design)
- iOS text sizes: default 17 pt, minimum 11 pt. Default (Large) scale: Large Title 34, Title 1 28, Title 2 22, Title 3 20, Headline 17 semibold, Body 17, Callout 16, Subhead 15, Footnote 13, Caption 1 12, Caption 2 11; line heights roughly 1.2 to 1.3 times the size (for example Body 17/22). — [Apple HIG, Typography](https://developer.apple.com/design/human-interface-guidelines/typography)
- Apple: avoid thin and light font weights, especially when small; keep hierarchy when users change text size; let text grow to at least 200%; at large sizes avoid truncation and reduce columns. — [Apple HIG, Typography](https://developer.apple.com/design/human-interface-guidelines/typography); [Apple HIG, Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- web.dev considers 16 px a low baseline for form text on Android and suggests about 20 px on mobile. — [web.dev, "Sign-in form best practices"](https://web.dev/articles/sign-in-form-best-practices)
- CSS now offers `env(preferred-text-scale)` and a `<meta name="text-scale" content="scale">` tag for following the user's system text size; MDN warns not to combine the two (text would be scaled twice) and prefers the meta tag. — [MDN, env()](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/env)

### Inferences
- Suggested phone type scale in CSS (rem-based so user settings apply): body 1rem (16 px) to 1.0625rem (17 px), secondary text 0.875rem (14 px), captions no smaller than 0.75rem (12 px), section titles 1.25 to 1.375rem (20 to 22 px), screen title 1.75rem (28 px), line-height about 1.3 for UI text and 1.5 for reading text. This is the iOS scale mapped to CSS px; Material's scale is similar but was not verified in this run.
- One design for both platforms: neutral components (no fake iOS or Material chrome), system font, bottom bar, top bar with a left-aligned in-app Back arrow on sub-pages (works for both; the Android system Back does the same thing through browser history), sheets that close on Back.
- Size text in `rem`, never fix heights on text containers, and test at 200% text size.

### Gaps
- Material Design 3 type scale and M3 navigation-bar specifics (heights, label rules) could not be read from the source site.
- Browser support for `env(preferred-text-scale)` / `meta text-scale` on phones was not verified; treat as progressive enhancement.
- No source was read on platform differences in details such as switch/checkbox styling, action sheet vs menu, title alignment, or iOS's 2025 "Liquid Glass" tab bar changes; nothing is claimed about them.
- No source was read on iOS PWA-specific limits (install flow, storage, notifications).

## 8. Common mobile web UX mistakes

### Takeaway
The repeat offenders are: hiding all navigation, small or crowded targets, gesture-only actions, sheets that trap the user, forms that fight the keyboard, disabled zoom, and layouts that ignore notches, browser toolbars and the keyboard.

### Cited Findings
- Hiding all navigation behind a menu: lower discovery (over 20% drop) and slower tasks (15% on mobile). — [NN/g, hamburger menus](https://www.nngroup.com/articles/hamburger-menus/)
- Treating mobile-first as mobile-only (carrying hidden navigation and sparse layouts to larger screens). — [NN/g, hamburger menus](https://www.nngroup.com/articles/hamburger-menus/)
- Designing around a single assumed grip or the "thumb zone" chart. — [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- Small targets or targets packed together; placing dangerous actions beside common ones. — [web.dev, tap targets](https://web.dev/articles/accessible-tap-targets); [UXmatters 2017](https://www.uxmatters.com/mt/archives/2017/03/design-for-fingers-touch-and-people-part-1.php)
- Key actions available only by swipe; swipes that mean different things in different states; destructive swipes without undo. — [NN/g, contextual swipe](https://www.nngroup.com/articles/contextual-swipe/)
- Sheets with no visible close control, sheets that ignore Back, stacked sheets, whole page flows inside a sheet, sheets hiding content the user needs. — [NN/g, bottom sheets](https://www.nngroup.com/articles/bottom-sheet/)
- Hiding the tab bar during navigation, or hiding/disabling tabs when empty. — [Apple HIG, Tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars)
- Disabling zoom with `user-scalable=no` or `maximum-scale`. — [MDN, viewport meta element](https://developer.mozilla.org/en-US/docs/Web/HTML/Guides/Viewport_meta_element)
- Using `100vh` for full-height screens, which overflows under mobile browser toolbars. — [web.dev, viewport units](https://web.dev/blog/viewport-units)
- Letting the keyboard cover the submit button; using `type="number"` for codes and IDs; missing `autocomplete`. — [web.dev, sign-in forms](https://web.dev/articles/sign-in-form-best-practices)
- Input text under 16 px, triggering iOS zoom on focus. — [CSS-Tricks](https://css-tricks.com/?p=339455)
- Generic validation messages (93% of benchmarked mobile sites), no indication of the current section in navigation (94%), no visible search submit button (27%). — [Baymard, mobile UX benchmark](https://baymard.com/blog/mobile-ux-ecommerce)
- Disabling text selection on content rather than only on controls; thin, small text. — [web.dev, Learn PWA](https://web.dev/learn/pwa/app-design); [Apple HIG, Typography](https://developer.apple.com/design/human-interface-guidelines/typography)
- Baymard rates 75% of mobile e-commerce sites as only "mediocre" for UX. — [Baymard](https://baymard.com/blog/mobile-ux-ecommerce)

### Inferences
- Pre-merge checklist for an agent building a phone screen: (1) viewport tag has `width=device-width` and `viewport-fit=cover`, no zoom lock; (2) every tappable thing is 44 to 48 px with 8 px gaps; (3) top-level nav visible in a bottom bar, 3 to 5 labelled items, current one highlighted; (4) fixed bars padded with safe-area insets; (5) heights use `dvh`/`svh`, not bare `vh`; (6) inputs are 16 px or more with correct `type`/`inputmode`/`autocomplete`; (7) submit button reachable with keyboard open; (8) every gesture has a visible button equivalent; (9) sheets close with X and Back, never stacked; (10) no horizontal page overflow at 320 to 360 px width; (11) works at 200% text size.

### Gaps
- Baymard's figures are from e-commerce sites specifically and the article's own numbers are internally inconsistent; they indicate frequency, not exact rates.
- Hover-dependent UI, slow tap response, intrusive banners/interstitials, and horizontal overflow are widely cited mobile mistakes, but no source for them was read in this run.
- Luke Wroblewski's "Mobile First" and his blog were not read; nothing here is drawn from them.
