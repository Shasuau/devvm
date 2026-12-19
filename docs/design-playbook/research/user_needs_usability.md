# User needs, usability and interaction design

Research date: 19 December 2026. Every item under "Cited Findings" was read from the linked page in this session unless marked otherwise. Dates of the sources are given because several are old but still the primary reference; where a source was re-reviewed by its publisher in 2026 that is noted. Checklists are under "Inferences" because they are my synthesis of the cited findings, not quotes.

## 1. Lightweight ways to identify user needs (solo developer / AI agent), and what to answer before designing a screen

### Takeaway
A solo developer can get most of the value of research with four cheap moves: write each need as a problem (not a solution) in the user's words, state the situation and motivation as a job story, list about ten top tasks, and watch about five people try the tasks before and after building. Shape the screen in words (places, actions, connections) before any visual design.

### Cited Findings

User needs (GOV.UK Service Manual)
- Learn needs by combining existing evidence (analytics, search logs, support/call data, past research) with interviews and observation of actual or likely users; also talk to people who work with users. Opinions from non-users are assumptions to test. — [GOV.UK Service Manual: Learning about users and their needs](https://www.gov.uk/service-manual/user-research/start-by-learning-user-needs)
- Format for a need: "I need/want/expect to [what the user wants to do] so that [why]". Optionally add who the user is, what triggers the need, and constraints. — [GOV.UK Service Manual](https://www.gov.uk/service-manual/user-research/start-by-learning-user-needs)
- A good need sounds like something a real user would say, is based on evidence, and describes the problem, not a solution (example: "needs a reminder", not "needs an email"). Keep the list short. — [GOV.UK Service Manual](https://www.gov.uk/service-manual/user-research/start-by-learning-user-needs)
- Include users who have problems and people who support other users, not only "typical" users. — [GOV.UK Service Manual](https://www.gov.uk/service-manual/user-research/start-by-learning-user-needs)

Jobs to be done / job stories (Intercom)
- A job story describes the situation (when, in what context), the motivation in that situation, and the expected outcome or anxieties. — [Intercom: Using job stories to design features](https://www.intercom.com/blog/using-job-stories-design-features-ui-ux/)
- Intercom's argument against persona-based user stories: personas are imagined people defined by attributes rather than by why they act; user stories couple the implementation to the motivation, so when a feature fails you cannot tell whether the design or the assumed motivation was wrong; they ignore context and anxieties. — [Intercom](https://www.intercom.com/blog/using-job-stories-design-features-ui-ux/)
- Process: start with the high-level job; break it into smaller jobs; observe how people solve it today; write job stories covering causes, anxieties and motivations; build a solution for each story and trace every UI element back to a job. — [Intercom](https://www.intercom.com/blog/using-job-stories-design-features-ui-ux/)

Top tasks (NN/g)
- Top tasks are the things users must be able to do; if they cannot, the product has failed. Aim for a short list of about 10. Lightweight ways to find them: ask stakeholders and survey users. Use the list to decide where effort goes, and include what users must do when things go wrong (disruption), not only the normal path. — [NN/g: Top tasks](https://www.nngroup.com/articles/top-tasks/)

Quick usability testing (NN/g)
- Model: problems found = N x (1 - (1 - L)^n), with L about 31% per user in Nielsen and Landauer's projects. One user finds about a third of problems; five users about 85%; about 15 finds nearly all. — [NN/g: Why you only need to test with 5 users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)
- Spend a 15-user budget as three rounds of five with a redesign between rounds, because fixes can fail or create new problems. Test 3 to 4 per group when user groups differ strongly. — [NN/g: 5 users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)
- A test needs a facilitator, realistic tasks, a design (prototype is fine) and a realistic participant. Participants think aloud. Task wording matters: small wording errors prime or confuse people. The simplest study takes about 3 days (plan, test 5 users, analyse). Remote unmoderated tests return a recording plus task success. Include people with disabilities where possible. — [NN/g: Usability testing 101](https://www.nngroup.com/articles/usability-testing-101/)
- Qualitative tests find problems; quantitative tests (task success, time on task) measure and compare and need larger samples (about 20 users is the figure NN/g links to from the 5-users article). — [NN/g: Usability testing 101](https://www.nngroup.com/articles/usability-testing-101/); [NN/g: 5 users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)

Analytics and feedback
- Measure how often users see each error message; use that to improve content and redesign the journey. — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- Base structure decisions on observed behaviour from usability tests, analytics and search logs. — [NN/g: Flat vs deep hierarchies](https://www.nngroup.com/articles/flat-vs-deep-hierarchy/)

Shaping before designing (Shape Up, Basecamp)
- Set an appetite (how much time the idea is worth) instead of an estimate; time is fixed, scope varies. — [Shape Up ch. 2: Principles of shaping](https://basecamp.com/shapeup/1.1-chapter-02)
- Wireframes are too concrete (they lock in detail and hide complexity); a few words are too abstract (no basis for trade-offs). Shaped work is rough, solved and bounded: main elements connected, big risks resolved, explicit "not doing" list. — [Shape Up ch. 2](https://basecamp.com/shapeup/1.1-chapter-02)
- Breadboard: list places (screens, dialogs, menus), affordances under each place (buttons, fields, and the interface copy), and connection lines showing where each affordance leads. It shows what connects to what without layout, so alternatives are cheap to try. Use fat-marker sketches only when the 2D arrangement itself is the problem. — [Shape Up ch. 4: Find the elements](https://basecamp.com/shapeup/1.3-chapter-04)

Krug (secondary sources only, see Gaps)
- Krug's first law is "Don't make me think"; chapters 2 and 3 argue that people scan rather than read, satisfice (take the first reasonable option) and muddle through, so pages should be designed for scanning. — [O'Reilly: Don't Make Me Think, ch. 2 listing](https://www.oreilly.com/library/view/dont-make-me/0321344758/ch02.html); [Wikipedia: Don't Make Me Think](https://en.wikipedia.org/wiki/Don%27t_Make_Me_Think)

Inclusive design (Microsoft)
- Three principles: recognize exclusion (it happens when we solve problems using our own biases), learn from diversity, solve for one and extend to many. — [Microsoft Inclusive Design](https://inclusive.microsoft.design/)
- Persona spectrum: a solution for a permanent limitation (one arm) also serves temporary (injured wrist) and situational (parent holding a baby) cases. Microsoft's training material says about 26,000 people a year in the US lose an upper extremity, but more than 20 million are affected once temporary and situational cases are counted. (From search-result excerpts of Microsoft pages, not a full read.) — [Microsoft Learn: Inclusive design principles](https://learn.microsoft.com/en-us/training/modules/inclusive-design-principles/3-inclusive-design-principles); [Inclusive 101 guidebook](https://inclusive.microsoft.design/articles/inclusive-101-guidebook)

### Inferences
Pre-design checklist (answer in writing, in the project's planning docs, before building a screen):
1. Who is the user and what situation are they in when they arrive here (device, time pressure, what they just did)?
2. What is the job story? "When [situation], I want to [motivation], so I can [outcome]." What are they anxious about?
3. Which top task (from a list of at most about 10) does this screen serve? If none, why does the screen exist?
4. How do they do this today (competitor, spreadsheet, paper)? What is annoying about that?
5. What is the single primary action on this screen? What is the minimum information needed to take it?
6. What does the user already know or has already told us (so we do not ask again)?
7. What can go wrong (bad input, no data, slow, offline, no permission) and what must the user be able to do then?
8. What is the evidence for each answer: observed, from analytics/support messages, or assumed? Mark assumptions.
9. What is the appetite, and what are we explicitly not building?
10. How will we know it works: a task five people can complete without help, plus one measurable signal (completion rate, error-message frequency, support questions).

Solo substitutes for a research team:
- No users yet: use the developer's own described situation as evidence level "assumed", breadboard the flow, then run a 5-person hallway or remote test as soon as a clickable build exists.
- An AI agent can do a heuristic walkthrough (section 2) and an accessibility pass (section 6) on every screen, but that does not replace watching a real person; say so in the report.
- Cheap continuing signals: error-message counts, search queries with no results, where people abandon a multi-step flow, and the wording users use in feedback (reuse it for labels).

### Gaps
- Gerry McGovern's formal top-task voting method (long list, users pick five) was not fetched; the NN/g page only names stakeholder interviews and surveys.
- Krug's book itself was not accessible; the "trunk test" details came only from low-quality secondary summaries, so they are not listed as findings.
- The 85%/5-user figure is a model average from 1990s projects; it applies to finding problems in one user group, not to measuring rates. No 2026 replication was looked for.
- No source was found in this session for how well AI-run heuristic reviews match human usability tests.

## 2. Core usability principles and their evidence

### Takeaway
Nielsen's ten heuristics remain the standard review list (unchanged since 1994, last reviewed by NN/g in January 2024). In practice they reduce to: always show status, speak the user's language, make things reversible, be consistent, prevent errors with constraints and defaults, show options instead of requiring memory, and cut everything that does not serve the task.

### Cited Findings

Nielsen's 10 heuristics
- 1 Visibility of system status: keep users informed with timely feedback. 2 Match with the real world: users' words, not internal jargon. 3 User control and freedom: clearly marked exit, undo/redo, cancel. 4 Consistency and standards: internal consistency plus platform and industry conventions. 5 Error prevention: remove error-prone conditions, use constraints and good defaults, warn before risky actions; fix high-cost errors first. 6 Recognition rather than recall: make options visible, help in context. 7 Flexibility and efficiency: accelerators (shortcuts, gestures) for experts without burdening novices. 8 Aesthetic and minimalist design: every extra element competes with the important ones. 9 Help users recognize, diagnose and recover from errors: plain language, precise problem, suggested fix. 10 Help and documentation: searchable, in context, concrete steps. — [NN/g: 10 usability heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/)

Cognitive load
- Cognitive load is the mental resource needed to operate the system. Intrinsic load (the task itself) cannot be removed; extraneous load (processing that does not help the task) should be minimized. Three tactics: remove visual noise, reuse familiar patterns and labels, and shift work off the user (less reading, remembering and deciding; redisplay what they entered; smart defaults). — [NN/g: Minimize cognitive load](https://www.nngroup.com/articles/minimize-cognitive-load/)

Hick's law
- Decision time grows with the number and complexity of choices (Hick and Hyman, 1952). Applications: fewer options where speed matters, break complex tasks into steps, highlight a recommended option, introduce features gradually; do not simplify to the point of losing meaning. — [Laws of UX: Hick's law](https://lawsofux.com/hicks-law/)

Fitts's law
- Time to hit a target depends on distance and size (Fitts, 1954); fast moves to small targets cause more errors. Applications: big enough targets, space between them, place them where the pointer or thumb already is. — [Laws of UX: Fitts's law](https://lawsofux.com/fittss-law/)
- NN/g recommends touch targets of at least 1 cm x 1 cm physical size, based on Parhi, Karlson and Bederson (2006) on thumb use and MIT Touch Lab fingertip measurements (fingertips 1.6 to 2 cm wide). Size comes first; spacing does not compensate for targets that are too small. Bigger for primary actions, use on the move, children and older adults. — [NN/g: Touch target size](https://www.nngroup.com/articles/touch-target-size/)

Progressive disclosure
- Show the few most important options first; offer the rest on request. It improves learnability, efficiency and error rate. Two conditions: get the split right (frequent things up front) and make the way to the rest obvious with a label that sets expectations. More than 2 levels of disclosure usually has low usability. Staged disclosure (wizards) is different: linear, and most users reach later steps. — [NN/g: Progressive disclosure](https://www.nngroup.com/articles/progressive-disclosure/)

Defaults
- Users lean heavily on defaults: in a 2005 Cornell study of search results, the top hit got 42% of clicks and the second 8%; when the two were swapped, the new top hit (the weaker one) still got 34% versus 12%. — [NN/g: The power of defaults](https://www.nngroup.com/articles/the-power-of-defaults/)
- Pre-fill the most common value when it can be predicted; a default also teaches what kind of answer is expected. Never default to an arbitrary choice (alphabetical first, whatever was listed first), and do not always default to the most expensive option. — [NN/g: The power of defaults](https://www.nngroup.com/articles/the-power-of-defaults/)
- "No default values" is one of NN/g's top 10 application design mistakes. — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/)

Feedback and response time
- 0.1 s feels instantaneous (no feedback needed beyond the result); up to 1 s keeps the flow of thought (delay is noticed; above 1 s show that the system is working); 10 s is the limit of attention (beyond it show percent-done progress, a way to cancel, and expected time). — [NN/g: Response time limits](https://www.nngroup.com/articles/response-times-3-important-limits/)

Undo versus confirmation
- Use confirmation dialogs only before actions with serious consequences, especially irreversible ones; routine confirmations train users to click through. Offer undo wherever possible, because some errors get through even good confirmations. — [NN/g: Confirmation dialogs](https://www.nngroup.com/articles/confirmation-dialog/) (2018, reviewed August 2026)
- Wording: name the specific item and consequence, not "Are you sure?"; label buttons with outcomes ("Delete file" / "Keep file"), not Yes/No; do not make the destructive choice the default. For the rarest, most dangerous actions, require a non-standard step such as typing a word, and keep that rare. — [NN/g: Confirmation dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- WCAG 3.3.4 (AA): for legal or financial commitments and for modifying or deleting user data, the submission must be reversible, checked, or confirmed after review. — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Keep destructive and confirming actions apart in space and appearance (Save next to Discard causes slips). — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/)

### Inferences
Heuristic review checklist for a screen (one line per heuristic):
1. After every action, does something visibly change within about 0.1 s, and is longer work shown as in progress?
2. Are all labels words the user would say? No IDs, codes or internal names leading a row.
3. Can the user cancel, go back and undo from here without losing work?
4. Same action, same word, same place as elsewhere in the app and as the platform does it?
5. Are impossible inputs prevented by the control (picker, constraint, default) instead of rejected later?
6. Is everything needed for the decision visible here, or must the user remember it from another screen?
7. Is there a faster path for a frequent user (shortcut, bulk action, remembered last choice)?
8. Could any element be removed without hurting the primary task?
9. Does each error say what happened and what to do, next to where it happened?
10. Is help available at the point of need (hint text, empty-state explanation), not only in docs?

Decision rule for destructive actions: reversible and low cost: just do it and offer undo. Reversible but confusing: do it, show a persistent undo. Irreversible or costly: specific confirmation with outcome-labelled buttons. Irreversible and catastrophic and rare: type-to-confirm.

### Gaps
- Laws of UX is a secondary summary; the original Hick (1952) and Fitts (1954) papers were not read. Hick's law was measured on simple stimulus-response choices, so applying it to menus of meaningful labelled options is an extrapolation.
- The defaults evidence is from search-result ranking (2005), not form defaults specifically.
- No quantitative study comparing undo versus confirmation error rates was found; the NN/g guidance is expert recommendation.

## 3. Information architecture and navigation

### Takeaway
Decide the structure (what exists, how it groups, what it is called) before choosing a navigation component. Keep navigation visible where space allows: NN/g measured that hidden (hamburger) navigation cut discoverability by more than 20% and slowed desktop tasks by at least 39%.

### Cited Findings

IA versus navigation
- IA is the content and functionality and how they relate; it is documented in lists and diagrams and is not itself visible. Navigation is the UI on top (global, local, utility nav, breadcrumbs, filters, footer). Define the IA first; a navigation pattern chosen for looks may not fit the depth of the content. IA work: content inventory, content audit, grouping by user-centred relationships, a controlled vocabulary for labels, metadata for related links. — [NN/g: IA vs navigation](https://www.nngroup.com/articles/ia-vs-navigation/)

Flat versus deep
- Flat structures make content easier to discover but risk long, overlapping menus; deep structures hide content and force generic labels. There is no fixed correct number of categories or levels; both extremes fail. Categories should be specific and non-overlapping; check for gaps. Deep sites need breadcrumbs or other shortcuts. Use card sorting to build the grouping and tree testing to check it. — [NN/g: Flat vs deep hierarchies](https://www.nngroup.com/articles/flat-vs-deep-hierarchy/)

Hidden versus visible navigation (179 participants, 6 live sites, phone and desktop)
- Navigation was used in 27% of desktop cases when hidden versus 48 to 50% when visible or combined; on mobile 57% hidden versus 86% combined. — [NN/g: Hamburger menus and hidden navigation hurt UX metrics](https://www.nngroup.com/articles/hamburger-menus/)
- Content discoverability dropped by more than 20% with hidden navigation on both devices. Task time: hidden was at least 39% slower on desktop and 15% slower on mobile. Perceived difficulty was about 21% higher than visible. — [NN/g: Hamburger menus](https://www.nngroup.com/articles/hamburger-menus/)
- Recommendation: on desktop do not hide navigation; show top-level items across the top or down the left. On mobile, show up to about 4 top-level links visibly; if there are more, hide some and add in-page links to important content. — [NN/g: Hamburger menus](https://www.nngroup.com/articles/hamburger-menus/)

Mobile patterns
- Top nav bar: few options only; costs space above the fold. Tab bar (bottom on iOS): persistent and most discoverable; about 4 to 5 items. Hamburger: holds large structures and suits browse-mostly content sites, but is the least discoverable; gesture-only menus are worse and can clash with OS gestures. Hub (home page as menu): suits apps where a session is one task; costs a return trip for every switch. Pick the pattern whose downside least hurts the most common tasks. — [NN/g: Mobile navigation patterns](https://www.nngroup.com/articles/mobile-navigation-patterns/)

Tabs
- Do not mix in-page tabs (swap a panel) and navigation tabs (go to another page) in one control. Use tabs only when users do not need to compare content across tabs and the non-default tabs are supplementary. One row only, above the panel; selected tab shown with at least two cues; labels of 1 to 2 plain words, not all caps; most-used tab first and selected by default. On mobile, accordions often work better. Keyboard support and correct ARIA roles are required. — [NN/g: Tabs, used right](https://www.nngroup.com/articles/tabs-used-right/) (2024, reviewed September 2026)

Search versus browse
- Search is both a preferred route for some users and the fallback when navigation fails, so it should be reachable from every page as a visible input box, wide enough for a typical query. Changing a search link to a box raised search use by 91% on Nielsen's own site. In an e-commerce study, first-query success was 51%, and almost half of users gave up after one failed search. — [NN/g: Search: visible and simple](https://www.nngroup.com/articles/search-visible-and-simple/) (2001)

Labels and wayfinding
- Unlabeled icons and "junk drawer" overflow menus are in NN/g's top 10 application mistakes: pair icons with text, group features into meaningful categories. — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/)
- WCAG 2.4.6 (AA): headings and labels describe topic or purpose. WCAG 3.2.6 (A, new in 2.2): help that repeats across pages appears in the same relative order. — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa); [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)
- Do not reuse the same page heading on different pages; the heading should name this page's content, with the wider section shown as a caption. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)

### Inferences
Navigation choice rules:
- 2 to 5 top-level destinations: show them all (top bar or sidebar on desktop, bottom bar on phones).
- More than 5: sidebar on desktop (it scales vertically and can group); on phones show the top 4 and put the rest behind "More", with in-page links to the important hidden ones.
- Admin tools with many sections: persistent left sidebar with grouped, text-labelled items; never hamburger-only on desktop.
- One-task-per-session tools: a hub home screen is acceptable.
- Tabs are for peer views of the same object, not for global navigation, and not when users must compare across them.

Wayfinding checklist: every screen has a unique, descriptive title; the current location is highlighted in the navigation; there is a visible way back or up; the same item is called the same thing everywhere; search (if the content is large enough to need it) is a visible box that tolerates typos and shows a useful no-results state.

Lightweight IA method for a solo developer: list every object and action the app has; group them by the user's tasks (not the database schema); name each group with the user's words; check by asking someone "where would you click to do X?" for the top tasks before building (an informal tree test).

### Gaps
- The hamburger study is from 2016 and the search figures from 2001/2002; user familiarity has changed since. No newer equivalent quantitative study was found in this session.
- No NN/g "search-dominant users" figure was confirmed; the fetched page did not contain it.
- Android/Material and Apple platform-specific navigation rules were not fetched (covered by per-surface researchers).
- No source was checked for a tested maximum number of sidebar items.

## 4. Forms and input

### Takeaway
Ask less, label everything visibly, keep what the user typed, and write errors that say how to fix the problem. The two main evidence bases disagree on timing: Baymard (e-commerce testing) recommends inline validation when the user leaves a field; GOV.UK (public services, widest range of users) validates on submit only. Both agree: never validate before the user has finished typing.

### Cited Findings

Fewer fields
- Average checkout had 11.3 form fields in 2024 (12.7 in 2019); Baymard says most need only 8. 17% of users have abandoned a checkout because it was too complex. — [Baymard: Checkout optimization, minimize form fields](https://baymard.com/blog/checkout-flow-average-form-fields)
- Proven reductions: one full-name field (people type full names into "First name"; 89% of sites still split it); hide Address line 2, coupon code and billing address behind a link or checkbox; delay account creation until after the main task; hide optional fields; use address lookup. — [Baymard: minimize form fields](https://baymard.com/blog/checkout-flow-average-form-fields)
- Know why each question is asked and ask only for what is needed (use a question protocol); ask for each piece of information only once per journey and pre-populate if needed again; allow "I do not know" where that is a valid answer. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- WCAG 3.3.7 Redundant Entry (A, new in 2.2): information already entered in a process is auto-filled or selectable, not asked again. — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)

Labels, hints, optional fields
- Placeholder text as a label is harmful: it disappears when typing (memory strain), users cannot check their answers, errors are harder to fix, filled-looking fields get skipped or mistaken for defaults, contrast is poor, and some screen readers do not announce it. Put labels and essential hints outside the field. Floating labels are better than placeholder-only but still worse than a label above the field. — [NN/g: Placeholders in form fields are harmful](https://www.nngroup.com/articles/form-design-placeholders/)
- Mark optional fields with "(optional)" in the label; never mark mandatory fields with asterisks. Hint text: one short sentence, no links. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- Missing form input labels were found on 51% of the top million home pages in February 2026; 33.1% of inputs were not properly labeled. — [WebAIM Million 2026](https://webaim.org/projects/million/)
- WCAG 3.3.2 (A): labels or instructions wherever input is required. WCAG 1.3.5 (AA): the purpose of common fields is programmatically determinable (in practice, the HTML autocomplete attribute). WCAG 2.5.3 (A): the accessible name contains the visible label text. — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)

Validation timing (sources conflict)
- Baymard: 31% of benchmarked e-commerce sites have no inline validation (the same article also says 32%). Validate when the user leaves the field; do not flag a field on focus or mid-typing; for fixed-length inputs (postcode, card number) validating at full length is fine. Remove the error as soon as the input becomes valid (recheck on each keystroke once an error is showing). Show positive confirmation for valid fields. Inline validation does not replace errors shown on submit. — [Baymard: Inline form validation](https://baymard.com/blog/inline-form-validation) (January 2024)
- GOV.UK: validate when the user tries to move on (submit/continue), not when they leave a field; as-you-type validation only if research shows it helps (for example a character count). Contradicts Baymard on timing. — [GOV.UK Design System: Validation](https://design-system.service.gov.uk/patterns/validation/)
- NN/g: do not show errors too early; use inline real-time feedback only for inputs users often get wrong. — [NN/g: Error-message guidelines](https://www.nngroup.com/articles/error-message-guidelines/)
- Always validate on the server; client-side validation can be bypassed or fail to load. GOV.UK turns off native HTML5 validation (novalidate) because its messages and styling cannot be made consistent. — [GOV.UK Design System: Validation](https://design-system.service.gov.uk/patterns/validation/)
- Be forgiving: accept reasonable formats (postcode with or without spaces) and strip spaces, hyphens and brackets yourself. — [GOV.UK Design System: Validation](https://design-system.service.gov.uk/patterns/validation/)

Showing errors
- On error: re-show the page with all answers kept (valid and invalid), prefix the page title with "Error: ", show an error summary at the top and move keyboard focus to it, and show a message next to each field in error with a red border on that field. — [GOV.UK Design System: Validation](https://design-system.service.gov.uk/patterns/validation/); [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- Wording: say what went wrong and how to fix it; reuse the words of the label; be specific per failure (empty, too long, wrong format); instruction for empty fields ("Enter your name"), description for limits ("Name must be 35 characters or less"). — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- Avoid: jargon ("unspecified error"), blame words ("forbidden", "illegal", "you forgot"), "please", "sorry", "valid/invalid", jokes ("oops"), and generic messages ("An error occurred", "This field is required"). GOV.UK reports that messages written this way were understood and recovered from in testing on live services. — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- NN/g adds: show the error near its source, never by colour alone, match severity (modal only for serious errors), preserve input, offer a likely fix the user can pick, do not blame, avoid humour that goes stale. — [NN/g: Error-message guidelines](https://www.nngroup.com/articles/error-message-guidelines/)
- Do not use field validation messages for eligibility, permission or service failures the user cannot fix; give those their own page or state. — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- WCAG 3.3.1 (A): errors are identified and described in text. 3.3.3 (AA): suggest the correction when known. — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)

Mobile input
- Numeric keyboards for card numbers, phone, postcode-style numbers and quantities reduced typos in Baymard testing (numeric keys were several times larger than standard keys). Use type, inputmode and pattern together. Turn autocorrect off for names, addresses and email; turn autocapitalize off for email and URLs and set it to words for names. Format examples must be typeable on the keyboard shown. Keep keyboard type consistent across related fields. — [Baymard: Mobile form usability, touch keyboards](https://baymard.com/blog/mobile-touch-keyboards) (2015; benchmark figures are old: 54% of sites then failed to invoke the right keyboards)
- Avoid sliders where possible; dragging is hard for some users. WCAG 2.5.7 (AA, new in 2.2): any drag action needs a single-pointer alternative. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/); [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)

Multi-step forms
- GOV.UK: start with one question (one thing) per page; group several only when research supports it. Make the question the page heading. Always include a Back link and never break the browser back button. Label the button "Continue". — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- Progress indicators: test without one first; if needed use a simple "Question X of Y" and only show a total you can count reliably. The one study GOV.UK cites (removing a 12-step indicator from Carer's Allowance) found no effect on completion rate or time. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- NN/g: wizards suit infrequent processes and novices (simpler pages, fewer errors, branching hides irrelevant steps); they are tedious for repeated expert use, where a single page is better. Show the list of steps with the current one highlighted, name the next step on the button, let users save and resume, make each step self-sufficient, reuse earlier choices as defaults. Contradicts GOV.UK on showing a step list. — [NN/g: Wizards](https://www.nngroup.com/articles/wizards/) (2017)
- WCAG 3.3.8 Accessible Authentication (AA, new in 2.2): login must not depend on a cognitive test (remembering or transcribing) unless there is an alternative or help; in practice allow paste and password managers. — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)

### Inferences
Default validation policy for an app (reconciling the conflict): never show an error while the user is still typing a field for the first time; validate on blur only for fields with clear format rules, and on submit for everything; once an error is shown, re-check on every keystroke and clear it immediately when fixed; on submit failure show a summary at the top, focus it, and mark each field; always repeat validation on the server. For public-service-style or accessibility-critical forms, GOV.UK's submit-only approach is the safer default. The difference between sources likely reflects audience and context (Baymard: checkout conversion; GOV.UK: all citizens including slow typists and assistive technology users).

Form checklist:
1. Every field justified (who uses the answer, what happens if we do not ask). Target the minimum.
2. Visible label above every field; hint text outside the field; no placeholder-only labels.
3. Mark optional, not required. One column. Field width hints at expected length.
4. Right control for the data: picker or radio for few options, defaults for the common case, no sliders for precise values.
5. Correct type, inputmode and autocomplete on every input; paste allowed everywhere, including passwords and one-time codes.
6. Accept messy input (spaces, dashes, case) and normalise it server-side.
7. Errors: specific, next to the field, in text plus colour, input preserved, summary on submit, focus moved.
8. Long or unfamiliar process: split into steps, one topic per step, back works, progress saved. Frequent expert task: one dense page.
9. Before commit on anything costly: a review step or undo.
10. Primary button labelled with the outcome ("Create invoice"), placed where the form ends, aligned with the fields.

Step-list disagreement: show a step list for short wizards with a fixed, known number of steps (setup, onboarding); omit or simplify it for branching flows where the count changes.

### Gaps
- Baymard's research is checkout-specific and much of the detail is paywalled; whether inline validation helps in non-commerce app forms was not established here.
- The Baymard touch keyboard article is from 2015; no updated benchmark was found (a Baymard labs page returned a server error).
- No evidence was fetched on single-column versus multi-column layouts, label position (top versus left) or button placement; those lines in the checklist are common practice, not cited findings.
- GOV.UK itself says it lacks research on whether client-side validation is needed and on the effect of omitting the required attribute.

## 5. States (empty, loading, error, partial, success, offline) and microcopy

### Takeaway
Every screen has more states than the "full of data" one, and each should say what is happening and what the user can do next. Timing thresholds from NN/g: under 1 s show nothing extra, 2 to 10 s show a spinner or skeleton, over 10 s show real progress with a way to cancel.

### Cited Findings

Loading
- Under 1 s: no skeleton and no spinner (they only add flicker). Under 10 s: a skeleton (full-page loads) or a spinner (a single module such as a card or video; roughly 2 to 10 s). Over 10 s: a progress bar with an explicit duration estimate. — [NN/g: Skeleton screens 101](https://www.nngroup.com/articles/skeleton-screens/) (2023, reviewed September 2026)
- Skeletons should mirror the real page layout; a "frame only" skeleton (header and footer, empty middle) makes users think the page is broken. Skeletons are wrong for uploads, downloads and conversions; use a progress bar. Shimmer animation can distract and cause accessibility problems. Skeletons improve perceived speed only; they do not replace making it faster. — [NN/g: Skeleton screens 101](https://www.nngroup.com/articles/skeleton-screens/)
- When total work is unknown, show absolute progress (items processed so far); a generic spinner is the last resort. Long operations need a visible way to interrupt. — [NN/g: Response time limits](https://www.nngroup.com/articles/response-times-3-important-limits/)
- Never show "No records" while content is still loading; users may leave and lose trust. — [NN/g: Designing empty states in complex applications](https://www.nngroup.com/articles/empty-state-interface-design/)
- Moving or auto-updating content that lasts over 5 s needs a way to pause, stop or hide it (WCAG 2.2.2, A). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)

Empty
- An empty state has three jobs: communicate status (finished, and there is nothing, versus still loading or failed), teach what the area is for and how it gets filled, and give a direct path (a button to start the task; optionally demo data or "learn more"). Never leave the area blank, and never tell users to do something without saying how or where. Example of a no-results message: "There are no records to display for the selected date range." — [NN/g: Designing empty states in complex applications](https://www.nngroup.com/articles/empty-state-interface-design/)

Error
- Say what went wrong, why, and how to resolve it, in the user's language; keep their input; show it near the source; match severity. — [NN/g: Error-message guidelines](https://www.nngroup.com/articles/error-message-guidelines/)
- Separate failures the user cannot fix (service down, not found, no permission) from validation errors, and give them dedicated pages or states: "There is a problem with the service", "Page not found", "Service unavailable". — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)

Success and status messages
- For simple actions the visible result is the feedback (the new item appears in the list); no extra confirmation is needed. For complex or bulk actions use a persistent banner or summary; for long-running tasks use a banner plus another channel (notification, email). — [GitHub Primer: Accessible notifications and messages](https://primer.style/accessibility/toasts/)
- GitHub's Primer design system recommends against toasts: auto-dismissing ones risk failing WCAG 2.2.1 Timing Adjustable, they are often disconnected from the triggering control in reading order, controls inside them must be keyboard reachable, and they are easily missed on large screens or under magnification. — [GitHub Primer: toasts](https://primer.style/accessibility/toasts/)
- Other design systems still allow toasts with limits: Red Hat says timed toasts should stay about 8 seconds, always be dismissible, and important messages should persist. (From a search summary, not a full read.) — [Red Hat design system: Alert accessibility](https://ux.redhat.com/patterns/alert/accessibility/)
- WCAG 4.1.3 Status Messages (AA): status messages must be exposed to assistive technology without moving focus: role="status" for success and results, role="alert" for errors and warnings, role="log" or a live region for progress. Using role="alert" or assertive live regions for unimportant messages is a listed failure. — [W3C: Understanding 4.1.3 Status Messages](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html)
- Poor feedback is NN/g's number one application design mistake: show the system state and how the input was interpreted. — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/)

Offline and partial
- Tell users the current state and what they can still do; say whether the problem is theirs (disconnected) or yours (server). Example copy: "Messages will be sent when the network is restored." — [web.dev: Offline UX design guidelines](https://web.dev/articles/offline-ux-design-guidelines)
- Degrade per element, not per screen: disable what needs the network (for example buying) and keep the rest usable. Show "last updated" where freshness matters. — [web.dev: Offline UX](https://web.dev/articles/offline-ux-design-guidelines)
- Queue offline actions and send them when the connection returns; show saved-but-not-synced as visibly different from synced; never block the whole screen with a loading modal while syncing. — [web.dev: Offline UX](https://web.dev/articles/offline-ux-design-guidelines)
- When the connection returns, signal it without blocking; for reading content, offer "tap to refresh" instead of replacing content mid-read. — [web.dev: Offline UX](https://web.dev/articles/offline-ux-design-guidelines)
- Use plain, action-based wording rather than technical terms; do not rely on colour or greying out alone to show state; pair icons with text. — [web.dev: Offline UX](https://web.dev/articles/offline-ux-design-guidelines)

Microcopy and UX writing
- In Nielsen's 1997 study 79% of users scanned new pages and 16% read word for word. Measured usability gains: concise text (about half the words) +58%, scannable layout +47%, objective non-promotional language +27%, all three +124%. — [NN/g: How users read on the web](https://www.nngroup.com/articles/how-users-read-on-the-web/)
- Rules from the same study: one idea per paragraph, conclusion first, meaningful rather than clever subheadings, bulleted lists, no marketing exaggeration. — [NN/g: How users read on the web](https://www.nngroup.com/articles/how-users-read-on-the-web/)
- Buttons and dialog choices should name the outcome ("Delete file"/"Keep file"), not Yes/No or OK. — [NN/g: Confirmation dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Wizard buttons should name the next step rather than a generic "Next". — [NN/g: Wizards](https://www.nngroup.com/articles/wizards/); GOV.UK instead standardises on "Continue" for question pages — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- Lead with human-readable information; push IDs and codes to less prominent positions. — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/)

### Inferences
State inventory to complete for every data-driven screen or component before calling it done:

| State | Must show | Must not |
|---|---|---|
| Loading, first time | Nothing under about 1 s; then skeleton shaped like the content (page) or spinner (component) | Flash a spinner for fast loads; show "no items" |
| Loading, long (over 10 s) | Determinate progress or items-so-far, cancel, what is happening | Indeterminate spinner alone |
| Empty, first use | What this is for, how to add the first item, a button to do it | Blank area |
| Empty, no results | That the filter/search matched nothing, the query, a way to clear or widen | Same message as first use |
| Partial | The data that did load, with a marked gap and retry for the part that failed | Fail the whole screen for one failed part |
| Error, user-fixable | What and how to fix, next to the cause, input preserved | Generic "Something went wrong" |
| Error, system | Plain statement, that their data is safe (if true), retry, alternative path | Blame, codes without words |
| Success | The result itself; persistent message for complex or delayed actions; undo where possible | A toast as the only record of something important |
| Offline / stale | What still works, what is queued, last-updated time | Lock the whole UI |
| No permission | That the thing exists but is not available to them and who can grant it (or 404 if existence must be hidden) | A broken-looking empty screen |

Practical delay rule for spinners: delay showing any loading indicator until a few hundred milliseconds have passed, so fast responses show nothing. This follows from the "under 1 s show nothing" guidance; the exact delay is a judgement call, not a cited number.

Microcopy rules of thumb: verb plus object on buttons; the same word for the same thing everywhere; sentence case; no "please", "sorry", "oops", "invalid"; front-load the important word; half the words you first wrote.

### Gaps
- The NN/g toast article URL I tried returned 404; no NN/g position on toasts is recorded here. Material Design and Carbon snackbar durations were not verified.
- No primary evidence was found comparing skeletons with spinners on measured task performance; the NN/g guidance is expert recommendation, and published perceived-speed studies were not checked.
- The reading statistics are from 1997; newer eye-tracking work (F-pattern) and GOV.UK's content guidance (the page has moved to a new publishing-guidance site) were not read.
- Optimistic UI (showing success before the server confirms) was not researched.

## 6. Accessibility as a usability baseline (WCAG 2.2 AA)

### Takeaway
WCAG 2.2 AA is the working baseline; the checks that matter most for app UIs are keyboard operation with visible, unobscured focus, 24 px minimum targets, labelled controls, text contrast 4.5:1 and component contrast 3:1, reflow at 320 px, no drag-only or timing-only interactions, and status messages announced without moving focus. The most common real-world failures are basic: low contrast, missing labels, empty buttons and links.

### Cited Findings

Scale of the problem
- In February 2026, 95.9% of the top one million home pages had detectable WCAG failures, averaging 56.1 errors per page. Most common: low-contrast text 83.9%, missing image alt text 53.1%, missing form labels 51%, empty links 46.3%, empty buttons 30.6%, missing document language 13.5%. — [WebAIM Million 2026](https://webaim.org/projects/million/)
- 82.7% of home pages used ARIA; pages with ARIA averaged 59.1 errors versus 42 without. 22% of ARIA menus introduced barriers. — [WebAIM Million 2026](https://webaim.org/projects/million/)

New in WCAG 2.2 (A and AA)
- 2.4.11 Focus Not Obscured (AA): a focused element must not be entirely hidden by author content such as sticky headers, footers or banners. — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)
- 2.5.7 Dragging Movements (AA): anything done by dragging can also be done with single pointer presses. — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)
- 2.5.8 Target Size Minimum (AA): targets at least 24 by 24 CSS px. Exceptions: spacing (a 24 px circle centred on each undersized target does not overlap another target or its circle), an equivalent control elsewhere on the page, inline links in text, unmodified browser-default controls, and essential presentation (map pins). — [W3C: Understanding 2.5.8 Target Size (Minimum)](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)
- 3.2.6 Consistent Help (A), 3.3.7 Redundant Entry (A), 3.3.8 Accessible Authentication (AA): see sections 3 and 4. 4.1.1 Parsing was removed. 2.4.13 Focus Appearance (2 px perimeter, 3:1 change) is AAA only. — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)
- NN/g's usability recommendation for touch is larger than the WCAG minimum: about 1 cm x 1 cm physical. — [NN/g: Touch target size](https://www.nngroup.com/articles/touch-target-size/)

Existing criteria most relevant to app UIs
- Keyboard: all functionality operable by keyboard (2.1.1, A); no keyboard trap (2.1.2, A); focus order preserves meaning (2.4.3, A); focus indicator visible (2.4.7, AA); receiving focus or changing a setting does not unexpectedly change context (3.2.1, 3.2.2, A). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Contrast and colour: text 4.5:1, large text 3:1 (1.4.3, AA); UI components and meaningful graphics 3:1 against adjacent colours (1.4.11, AA); colour is never the only signal (1.4.1, A). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Zoom and reflow: text resizes to 200% without loss (1.4.4, AA); content works at 320 CSS px wide without two-directional scrolling (1.4.10, AA); survives user text spacing of line height 1.5, paragraph spacing 2x, letter 0.12x and word 0.16x font size (1.4.12, AA). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Hover and focus popups (tooltips, menus) are dismissible, hoverable and persistent (1.4.13, AA). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Pointer: multipoint or path gestures have a single-pointer alternative (2.5.1, A); actions fire on release with a way to abort, not on press (2.5.2, A). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Time and motion: time limits can be turned off, adjusted or extended (2.2.1, A); auto-moving content over 5 s can be paused (2.2.2, A); nothing flashes more than three times a second (2.3.1, A). Being able to disable interaction-triggered motion (2.3.3) is AAA, not AA. — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa)
- Names and states: every component exposes name, role and state to assistive technology (4.1.2, A); labels or instructions for inputs (3.3.2, A); visible label text is in the accessible name (2.5.3, A); status messages announced without focus change (4.1.3, AA). — [W3C WCAG 2.2 quick reference](https://www.w3.org/WAI/WCAG22/quickref/?versions=2.2&levels=aaa); [W3C: Understanding 4.1.3](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html)

Screen reader and ARIA basics
- "No ARIA is better than bad ARIA": a role is a promise that the author has implemented the expected keyboard behaviour, which browsers do not add for a div the way they do for native controls; ARIA can also override and hide an element's real meaning. — [W3C ARIA Authoring Practices Guide: Read me first](https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/)
- APG examples are not guaranteed to work in every browser and assistive technology combination; testing is essential, and mobile/touch support is not documented and some ARIA features are unsupported on mobile browsers. — [W3C APG: Read me first](https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/)
- Make the question the label or legend and the page heading so screen reader users hear it once; error messages get a hidden "Error:" prefix; add "Error: " to the page title on failure. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/); [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/); [GOV.UK Design System: Validation](https://design-system.service.gov.uk/patterns/validation/)
- Placeholder text is not reliably announced by screen readers and usually fails contrast. — [NN/g: Placeholders in form fields are harmful](https://www.nngroup.com/articles/form-design-placeholders/)

### Inferences
Minimum accessibility pass for every screen (an agent can check most of this in code and by keyboard):
1. Use native elements first (button, a, input, select, dialog, details). Add ARIA only for what HTML cannot express, and then implement the full keyboard pattern from the APG.
2. Tab through the whole screen: everything reachable, order follows the visual order, focus always visible, never hidden under a sticky bar, no traps, Escape closes overlays and focus returns to the trigger.
3. Every input has a programmatic label; every icon-only button has an accessible name; every image has alt text (empty alt if decorative); page has a language and a unique title.
4. Text contrast at least 4.5:1; borders of inputs, icons and focus rings at least 3:1; no meaning by colour alone (add text or icon).
5. All targets at least 24 x 24 CSS px; aim for about 44 to 48 px on touch surfaces for primary controls.
6. Works at 320 px wide and at 200% zoom with no horizontal scrolling or clipped text.
7. No drag-only, swipe-only, hover-only or long-press-only functions; each has a tap or click alternative.
8. Respect the reduced-motion setting, even though the criterion is AAA; nothing auto-plays over 5 s without a pause control.
9. Dynamic changes (saved, error, results loaded) are announced via role="status" or role="alert" without stealing focus.
10. Login allows paste and password managers; no puzzles; sessions warn before timing out.

The WebAIM data implies that the highest-yield checks are the cheapest: contrast, labels, and names on buttons and links cover the bulk of detected failures; and that adding ARIA correlates with more errors, so "fewer custom widgets" is itself an accessibility strategy.

### Gaps
- The "about 44 to 48 px" touch figure reflects Apple (44 pt) and Material (48 dp) platform guidance, which was not fetched in this session; only the WCAG 24 px minimum and NN/g 1 cm figures are sourced.
- WebAIM's automated testing detects only a portion of WCAG failures and covers home pages, not logged-in app screens.
- Legal status (for example the European Accessibility Act applying from June 2025, or which WCAG version regulations reference) was not researched.
- Screen reader usage patterns (which readers, how users navigate by headings) were not researched; the WebAIM screen reader survey would be the source.
- WCAG 3.0 status as of December 2026 was not checked.

## 7. The most common usability mistakes in modern web apps

### Takeaway
The recurring mistakes are omissions, not exotic bugs: no feedback, unlabeled or placeholder-labelled controls, vague errors, hidden navigation, missing defaults, overused modals, tiny targets, and unhandled empty/loading/error states.

### Cited Findings
- NN/g's top 10 application design mistakes: (1) poor feedback; (2) inconsistency; (3) bad error messages; (4) no default values; (5) unlabeled icons; (6) hard-to-acquire targets (weak signifiers, tiny click areas); (7) overuse of modals, which hide the context users need; (8) meaningless information such as IDs and codes shown prominently; (9) junk-drawer overflow menus; (10) destructive actions next to confirming ones. — [NN/g: Top 10 application-design mistakes](https://www.nngroup.com/articles/top-10-application-design-mistakes/) (2019)
- Hiding navigation behind a hamburger on desktop: discoverability down more than 20%, tasks at least 39% slower. — [NN/g: Hamburger menus](https://www.nngroup.com/articles/hamburger-menus/)
- Placeholder text used as the label. — [NN/g: Placeholders in form fields are harmful](https://www.nngroup.com/articles/form-design-placeholders/)
- Too many form fields (average 11.3 where 8 would do), split name fields, forced early account creation. — [Baymard: minimize form fields](https://baymard.com/blog/checkout-flow-average-form-fields)
- Validating too early, or only on submit with errors that are hard to find; not clearing an error once it is fixed. — [Baymard: Inline form validation](https://baymard.com/blog/inline-form-validation)
- Generic error text ("An error occurred", "This field is required"), blame or jokes, clearing the user's input on error. — [GOV.UK Design System: Error message](https://design-system.service.gov.uk/components/error-message/)
- Routine "Are you sure?" dialogs with Yes/No buttons instead of undo. — [NN/g: Confirmation dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Blank empty states, or "no records" shown while still loading. — [NN/g: Designing empty states](https://www.nngroup.com/articles/empty-state-interface-design/)
- Skeletons or spinners flashed for sub-second loads; frame-only skeletons; spinners for waits over 10 s. — [NN/g: Skeleton screens 101](https://www.nngroup.com/articles/skeleton-screens/)
- Auto-dismissing toasts as the only carrier of important information. — [GitHub Primer: toasts](https://primer.style/accessibility/toasts/)
- More than two levels of progressive disclosure; too many or multi-row tabs; content users need to compare split across tabs. — [NN/g: Progressive disclosure](https://www.nngroup.com/articles/progressive-disclosure/); [NN/g: Tabs, used right](https://www.nngroup.com/articles/tabs-used-right/)
- Low-contrast text (83.9% of home pages), unlabeled inputs (51%), empty buttons (30.6%) and links (46.3%). — [WebAIM Million 2026](https://webaim.org/projects/million/)
- Custom ARIA widgets that promise behaviour they do not implement. — [W3C APG: Read me first](https://www.w3.org/WAI/ARIA/apg/practices/read-me-first/)
- Blocking the whole UI while syncing, or failing the whole screen when offline. — [web.dev: Offline UX](https://web.dev/articles/offline-ux-design-guidelines)
- Breaking the browser back button in multi-step flows. — [GOV.UK Design System: Question pages](https://design-system.service.gov.uk/patterns/question-pages/)
- Asking again for information already given (now a WCAG 2.2 Level A failure, 3.3.7). — [W3C: What's new in WCAG 2.2](https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/)

### Inferences
"Definition of done" gate an agent can run on any screen before opening a PR (each maps to a cited mistake above):
1. Primary action is obvious and there is exactly one per view.
2. Every action gives visible feedback; waits over 1 s show progress.
3. All states built: loading, empty (first use and no results), error, partial, success, offline where relevant.
4. All controls have visible text labels; no placeholder-only inputs; no icon-only buttons without a name.
5. Sensible defaults filled; nothing asked twice; optional fields hidden or marked.
6. Errors are specific, in place, and keep input; destructive actions are undoable or specifically confirmed and placed away from the primary action.
7. Navigation visible on desktop; current location marked; back works; deep links restore state.
8. No modal where an inline or page pattern would keep context.
9. Keyboard pass, 24 px targets, contrast, 320 px reflow pass.
10. Copy pass: user's words, half the length, outcome-named buttons.

Typical AI-agent-specific risk (my inference, no source): generated UIs tend to ship only the populated state, use placeholder labels, add toasts for everything, and reach for custom div-based controls. The gate above targets exactly those.

### Gaps
- NN/g's mistakes list is from 2019 and is based on their consulting observations, not a frequency count; no ranked, quantified 2025-2026 list of web-app usability problems was found.
- Newer problem areas (AI chat interfaces, infinite scroll, cookie and consent dialogs, dark patterns) were not researched.
- No data was found on how often each mistake causes task failure, so the ordering here is not by measured severity.
