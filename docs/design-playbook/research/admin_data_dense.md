# Admin, internal and data-dense tools: tables, dashboards, approval flows, operator consoles

Research date: 2026-12-19. Claims are paraphrased. Reliability labels used below:

- **(read)** = I fetched the page and the claim comes from its content.
- **(snippet)** = the claim comes only from a search-result summary; the page itself was not opened. Treat as lower confidence.

Sources that were requested but could not be read are listed under Gaps in each section (notably Stephen Few, Tufte, Polaris, Atlassian, Lightning).

## Data tables: columns, alignment, density, sorting/filtering, pagination, row and bulk actions, mobile

### Takeaway
Design a table around four jobs (find, compare, view/edit one row, act on rows): a human-readable first column, left-aligned text, right-aligned tabular numbers, a sticky header, visible filter state, one or two inline row actions, and a batch bar that appears on selection. Use pagination (not infinite scroll) wherever people must refind or compare records, and on phones keep the identifier column pinned and let the rest scroll or collapse.

### Cited Findings

**What a table must support**
- Tables serve four core tasks: finding records that match criteria, comparing data, viewing/editing/adding a single row, and taking actions on records. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)

**Columns**
- The first column should be a human-readable identifier, not an auto-generated ID; default columns are ordered by importance with related columns next to each other. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Users should be able to show, hide and reorder columns, with a clear indicator when columns are hidden. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Choose a default set of visible columns based on what matters most on load; showing too many columns by default is a listed common mistake. Provide a prominent reset to the default view. (read) — [Pencil & Paper, Enterprise data tables](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Do not repeat the column title in every cell. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Do not give columns equal widths or stretch the table to full width for its own sake; narrow columns suit numbers, wide ones suit prose. (read) — [A List Apart, Web Typography: Tables](https://alistapart.com/article/web-typography-tables/)
- Freeze the header row and the first column when the table is larger than the screen; a subtle shadow on frozen parts helps orientation. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)

**Alignment and numerals**
- Left-align text; never center or justify it. Right-align numeric columns so magnitudes can be compared, which requires consistent decimal precision. Headings align the same way as their data. (read) — [A List Apart](https://alistapart.com/article/web-typography-tables/)
- Use tabular lining figures so digits share one width: `font-variant-numeric: lining-nums tabular-nums;`. (read) — [A List Apart](https://alistapart.com/article/web-typography-tables/)
- Right-align quantitative numbers (amounts, measures, percentages); "qualitative" numbers such as dates, postal codes and phone numbers may be left-aligned. No column should be center-aligned. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Vertical alignment: center when row content varies by up to about 3 lines, top-align beyond that, never bottom-align multi-line cells. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)

**Rules, stripes and hover**
- Use rules sparingly, thin and light, in one direction only; drop outer frames; vertical rules only if columns are too close to read. (read) — [A List Apart](https://alistapart.com/article/web-typography-tables/)
- Zebra striping is disputed. NN/g lists borders, zebra striping and hover highlight as aids to keeping one's place. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/); contradicted by [A List Apart](https://alistapart.com/article/web-typography-tables/) (avoid stripes and fills; if used, subtle and only in the reading direction) and [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables) (avoid stripes in interactive tables because they collide with hover, focus, selected and disabled states).
- Keep the row hover state on, even for non-interactive rows. (read) — [IBM Carbon, Data table usage](https://carbondesignsystem.com/components/data-table/usage/)

**Density**
- Carbon row heights: xs 24px, sm 32px, md 40px (default), lg 48px, xl 64px (only for roughly two lines of content). Header, toolbar, batch bar and pagination should match the row size. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- A different scale: condensed 40px, regular 48px, relaxed 56px, with the density switcher as an icon control outside the table. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables). The two sources disagree on what "compact" means (24–32px vs 40px).
- Persist column and density settings per session or user account. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)

**Sorting, search, filtering**
- Sorting has three states (unsorted, ascending, descending); only the sorted column shows its icon, others show arrows on hover. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- Pick a default sort that fits the data: most recent first or most urgent first. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Filters should be discoverable, fast and powerful with transparent syntax, and active filters must be visibly indicated. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Search sits in the table toolbar under the title; the toolbar holds global table actions, at most five, with the rest in an overflow menu. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- Highlight search matches inside rows. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)

**Pagination vs infinite scroll**
- Avoid infinite scroll when users need to find a specific item, compare items far apart in a long list, or only review top results. Its costs: hard to refind items, a false sense of completeness, unreachable footer, accessibility and load problems. (read) — [NN/g, Infinite Scrolling](https://www.nngroup.com/articles/infinite-scrolling-tips/)
- Pagination gives landmarks and returns users to a small, manageable set; "Load more" keeps the footer reachable, signals more exists and loads less up front, at the cost of a click. Infinite scroll fits homogeneous, goal-less streams. (read) — [NN/g, Infinite Scrolling](https://www.nngroup.com/articles/infinite-scrolling-tips/)
- Pagination goes at the bottom of the table; the simple form is prev/next plus current page, the advanced form adds items-per-page and jump-to-page. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- Use skeleton states rather than spinners when extra load time is expected. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)

**Row actions and detail**
- Inline row actions work only for one or two actions; more become crowded icons or get hidden behind hover or an "Actions" menu, hurting discoverability and accessibility. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Carbon: fewer than three row actions as inline icon buttons, otherwise an overflow menu; menus are visible by default and always stay visible on touch devices even if hover-reveal is enabled. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- Hover-reveal of row actions is recommended by one source to cut clutter. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables); in tension with [NN/g](https://www.nngroup.com/articles/data-tables/) on discoverability and with Carbon's touch behavior above.
- For viewing or editing one record, prefer a non-modal side panel or separate window that keeps the table visible; avoid modals for deep editing; in-place editing only for narrow tables; accordions/expanding rows with caution. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- If expanded-row content feels cramped, move it to a dedicated page or side panel. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)
- Edit low-stakes fields inline; put high-stakes fields behind a modal, sidebar form or expanded row to add deliberate friction; give success feedback. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)

**Bulk actions**
- Provide a per-row checkbox, put batch buttons above or below the table, and offer "Select all" when whole-dataset actions are common. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- The header checkbox has an indeterminate state; selecting a row raises a batch action bar at the top of the table; while it is active, per-row actions are disabled; exit with Cancel or by deselecting all. (read) — [IBM Carbon](https://carbondesignsystem.com/components/data-table/usage/)

**Mobile**
- Build the full table first, then use the small screen as a reason to cut content. Wordy tables may fit only two columns; numeric ones fit more. (read) — [NN/g, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)
- Lock column headers on tall tables; if horizontal scroll is needed, lock the left label column. Horizontal scroll is acceptable only if signposted, best by a visibly cut-off column or arrows inside the table (dots are easy to miss). (read) — [NN/g, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)
- Forcing landscape is a last resort. Let users pick which rows/columns to see; avoid toggles that make them remember values across views; group related attributes in accordions. (read) — [NN/g, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)
- Simple tables can be restacked into labelled blocks under a media query (hide the header row, repeat labels per cell); tables used for column comparison should instead hide non-essential columns behind a toggle; wide tables can scroll inside a wrapper with `overflow-x` and `white-space: nowrap`. (read) — [A List Apart](https://alistapart.com/article/web-typography-tables/)

### Inferences
- A safe agent default: left text, right numbers with `tabular-nums`, headers aligned like their column, 1px light horizontal dividers, hover highlight, no zebra stripes (two of three sources oppose them in interactive tables), sticky header, 40px rows on desktop with a compact 32px option.
- On touch screens, row actions must always be visible (no hover), and rows need a taller tap target than the dense desktop setting; a list-of-cards layout per record is the natural fit for an approval queue on a phone, because the task is "act on one record", not "compare columns".
- For audit logs and run histories (find and refind tasks), use pagination or "Load more" with a visible total, never silent infinite scroll.

### Gaps
- Shopify Polaris, Atlassian, Salesforce Lightning and GitHub Primer table guidance were not read; no claims from them are included.
- Carbon's data-table page gives no alignment rules and no responsive breakpoints; NN/g's table article does not cover alignment or pagination.
- No source read gave a tested rule for when to collapse a table to cards on mobile, or minimum row heights for touch (covered by the mobile-ergonomics researcher).
- No quantitative evidence (task times, error rates) was found for any density setting.

## Dashboards: what to show, KPI cards, chart selection, avoiding "dashboard soup", status and alerting design

### Takeaway
A dashboard is one screen that communicates critical information for quick action, not an exploration tool; encode quantities with length and position (bars, lines, bullet charts), and keep pies, gauges, 3D and colour-as-quantity out. Status needs at least two cues (colour plus icon/shape plus text label), a small fixed colour vocabulary, and should appear only where someone must act.

### Cited Findings

**Purpose and scope**
- A dashboard is a single-page set of visualizations giving at-a-glance information for quick action; it is not for exploration and should need minimal interaction. Portals (gateways to many tools) are a different thing. (read) — [NN/g, Dashboards: Making Charts and Graphs Easier to Understand](https://www.nngroup.com/articles/dashboards-preattentive/)
- Operational dashboards serve time-sensitive decisions on changing data and must make unacceptable deviations obvious at once; analytical dashboards serve less urgent investigation but still need a single-screen view. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)

**Chart selection**
- Length and 2D position are the most accurate encodings for quantity; area, angle and shape stand out but are hard to judge; colour has no natural order and should not encode quantity. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)
- Bars (sorted) for comparison, lines for trends, scatterplots for relationships. Avoid pie/donut except to show one overwhelming share; avoid treemaps on simple dashboards; replace radial gauges with linear bullet charts; never 3D. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)
- Primer's limits: at most 5 lines in a line chart; stacked area ideally 3, max 5; at most 10 bars when comparing different items; grouped bars up to 4 per group and 6 groups; stacked bars up to 5 segments and 10 bars; pie/donut at most 5 slices with the rest merged into "other". (read) — [GitHub Primer, Data visualization](https://primer.style/product/ui-patterns/data-visualization/)
- Primer does not support new donut charts or sparklines; supported types are bar, line, area and progress bars. (read) — [GitHub Primer](https://primer.style/product/ui-patterns/data-visualization/)
- Label axes by default (omit only when obvious, e.g. dates); a legend is required for more than one series unless series are labelled directly; charts should offer a table view of the data and CSV download. (read) — [GitHub Primer](https://primer.style/product/ui-patterns/data-visualization/)
- Contrast: text 4.5:1, chart marks 3:1 against background; lines 2px; second and later lines use different stroke styles and marker shapes so they can be told apart without colour. (read) — [GitHub Primer](https://primer.style/product/ui-patterns/data-visualization/)

**Status, badges, colour**
- Do not rely on colour alone: about 4.5% of people have colour-vision deficiency (far more men than women); use shape, borders and grouping, with colour as reinforcement. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)
- No colour set works for all colour-blindness types at 3:1, so extra cues are always needed. (read) — [GitHub Primer](https://primer.style/product/ui-patterns/data-visualization/)
- Carbon status types: icon indicator (icon + shape + colour + text label; for maximum attention), shape indicator (shape + colour + label; for tight spaces and large datasets), badge (numbered only on global header actions, up to three digits then "+"; dot when count is irrelevant), differential (must carry +/−, caret or arrow; colour optional). (read) — [IBM Carbon, Status indicator pattern](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- Carbon colour vocabulary: red = error/danger, orange = serious warning, yellow = warning, green = normal/success, blue = passive info or in progress, gray = draft/not started, purple = outlier/undefined. When several statuses are rolled up, show the highest-attention one. (read) — [IBM Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- Each indicator should combine at least two of colour, shape, symbol; the same page also says three of four elements (symbol, shape, colour, type) are needed for WCAG. The page is internally inconsistent; three is the safer target. Non-text contrast at least 3:1 and status must survive grayscale. (read) — [IBM Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- Use status indicators only when the user must act or the status is significant; otherwise plain text. More than five or six indicators on screen can overwhelm. Do not reuse one shape in different colours. Put the shape before the label and left-align stacks. (read) — [IBM Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- Severity tiers: high = immediate action (errors, destructive actions), medium = no immediate action or feedback/progress, low = ready to view or changed since last visit. (read) — [IBM Carbon](https://carbondesignsystem.com/patterns/status-indicator-pattern/)

### Inferences
- For a deploys/CI dashboard: lead with what needs action (failed or stuck runs), then a compact table of recent runs with an icon + word status per row; one or two small trend charts at most. A grid of many equal-weight cards is the "dashboard soup" the NN/g definition rules out, because nothing is at-a-glance.
- KPI card recipe consistent with the sources: one number, its label, a signed differential with an arrow (Carbon's differential indicator), and the comparison period; colour only reinforces.
- A healthy system should look mostly neutral (gray/plain text); colour is spent only on exceptions, which follows from Carbon's "only when action is needed" rule.

### Gaps
- Stephen Few ("Common Pitfalls in Dashboard Design", Perceptual Edge) was fetched but the PDF could not be converted to text, so his 13 pitfalls and definition are not cited here.
- Edward Tufte (data-ink ratio, chartjunk, sparklines) was not consulted; nothing above is attributed to him.
- No source read gave specific guidance on KPI card anatomy, on how many widgets fit a dashboard, or on alert thresholds and alert fatigue in monitoring UIs.
- Retool, Vercel and Stripe dashboard writing was not found or read for this section.
- Primer's stance against sparklines conflicts with common KPI-card practice; no second source was read to settle it.

## Approval, review and destructive-action flows; security-sensitive UX

### Takeaway
Match friction to how reversible and how wide-reaching the action is: undo for reversible actions, a specific named confirmation for irreversible ones, typed confirmation or a second person only for the rare highest-stakes cases. An approval request must state the exact action, its target and its effects, default to "no" on timeout, and be rare enough that people still read it.

### Cited Findings

**When to confirm, and habituation**
- Confirm only before serious, especially irreversible, actions; routine confirmations "cry wolf" and are clicked through automatically. Weigh severity against frequency (e.g. confirm only payments far above a user's usual range). (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Do not use modals for routine actions such as marking a task done; users go on autopilot. (read) — [Smashing Magazine, How To Manage Dangerous Actions](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Repeated warnings train people to dismiss them, giving the look of a safeguard without the function; friction should match the cost of being wrong. (read) — [AWS Builder Center, Keep the Friction Where It Matters (4 Nov 2026)](https://builder.aws.com/content/3Ld3UC6x9JtcEaL1Q31Lt49e0lf/keep-the-friction-where-it-matters-designing-confirmations-by-reversibility-not-convenience). Note: community-authored article; its strongest claims rest on one academic thesis and industry writing.

**A reversibility ladder**
- Tier 1, fully reversible, single resource: no modal; undo toast or delayed execution. Tier 2, reversible with effort: inline warning plus action-verb button. Tier 3, irreversible, moderate blast radius: single-person confirmation plus re-authentication or cooldown. Tier 4, irreversible with high blast radius or crossing a security boundary: multi-party approval and typed confirmation. Tier 5, unknown or out of scope: block and escalate, never auto-approve. (read) — [AWS Builder Center](https://builder.aws.com/content/3Ld3UC6x9JtcEaL1Q31Lt49e0lf/keep-the-friction-where-it-matters-designing-confirmations-by-reversibility-not-convenience)

**Wording and layout of a confirmation**
- Restate the request with identifying detail (file names, counts, amounts); never a bare "Are you sure?". Keep it brief, with extra detail behind progressive disclosure. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Buttons name the outcome ("Delete file" / "Keep file"), not Yes/No; do not make the dangerous answer the default, and probably have no default at all. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Title names the exact action and entity; key details in bold; a warning icon (also helps colour-blind users); button is verb + object or amount, e.g. "Delete API Key", "Pay $97". (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Vercel Geist: title is "Verb + Noun", never a question; description states the consequence and names the resource; a separate irreversibility line ending in "cannot be undone" is shown only when true; confirm label equals the title; avoid "Confirm", "OK", "Continue" and bare "Delete"; the success toast reuses the same verb ("Project deleted"). (read) — [Vercel Geist, Destructive Action Modal](https://vercel.com/geist/destructive-action-modal)
- Geist behaviour: Cancel, outside click and Escape dismiss; while loading both buttons are disabled; on API error keep the modal open with a plain-language error so the user can retry; return focus to the trigger after success. (read) — [Vercel Geist](https://vercel.com/geist/destructive-action-modal)

**Typed confirmation**
- Reserve an unusual step (typing a word) for the most dangerous, rare actions; used often, it becomes a new habit. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Geist: the phrase to type is the resource's own name for entity deletes (a verb phrase only when no entity exists); input is focused on open; primary button disabled until exact match; mark the phrase `translate="no"` so browser translation cannot break matching. Applies to delete, rotate, revoke, disconnect, downgrade, disabling a security setting. (read) — [Vercel Geist](https://vercel.com/geist/destructive-action-modal)
- A disabled submit button is acceptable in this one case because the requirement is clear. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Typing the name draws attention to the resource but does not prove the user understands the outcome. (snippet) — [Elastic EUI, Confirmation prompts](https://eui.elastic.co/pr_8098/new-docs/docs/patterns/confirmation-prompts)

**Undo and other guards**
- Provide undo wherever possible; it reduces anxiety and catches errors confirmations miss. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Undo suits reversible actions (trash, status change, edits) via a noticeable toast with an Undo button; a timer extends it to sends and transfers. It is not suitable for account deletion, legal submissions, purchases or most third-party API calls. Back it with soft deletion. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Inline guard: first click changes the button label to a confirmation, second click executes; add a 100–200ms delay against double-clicks and do not shift layout. For non-critical, misclick-prone actions. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Danger zone: a visually separated section at the bottom of settings holding only truly critical actions, each with its exact outcome described, optionally requiring password or 2FA. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Second-channel confirmation (push, authenticator, email) and passkeys (biometric, phishing-resistant, no device switch) suit sensitive operations; two-person approval (initiator requests, approver confirms or declines) suits high-stakes decisions. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- NN/g also mentions having a different user confirm the most dangerous actions. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)

**Approving actions proposed by an automated agent**
- Before a high-stakes, hard-to-reverse action the agent stops, states intent and reasoning, and waits for a structured approval. Suggested loop: classify risk by reversibility, blast radius and authorization scope; serialize a proposal with reasoning and expected side effects; deliver and wait with a hard timeout; record PENDING / APPROVED / REJECTED / TIMED_OUT in an append-only log. No answer means abort. (read) — [AWS Builder Center](https://builder.aws.com/content/3Ld3UC6x9JtcEaL1Q31Lt49e0lf/keep-the-friction-where-it-matters-designing-confirmations-by-reversibility-not-convenience)
- Show the target as clearly as the action: users can read a dialog as being about the action and miss which object it applies to. (read) — [AWS Builder Center](https://builder.aws.com/content/3Ld3UC6x9JtcEaL1Q31Lt49e0lf/keep-the-friction-where-it-matters-designing-confirmations-by-reversibility-not-convenience)

**Approval fatigue (evidence from push-MFA)**
- CISA recommends number matching (typing a number shown on the requesting screen into the approving device) as an interim mitigation for MFA fatigue where phishing-resistant MFA is not available. (snippet; the PDF could not be read) — [CISA, Implementing Number Matching in MFA Applications](https://www.cisa.gov/sites/default/files/publications/fact-sheet-implement-number-matching-in-mfa-applications-508c.pdf)
- Microsoft reports that number matching plus added context stopped fatigue attacks in its customer studies. (snippet; vendor claim) — [Microsoft Tech Community](https://techcommunity.microsoft.com/blog/identity/defend-your-users-from-mfa-fatigue-attacks/2365677)
- Number matching alone does not stop unlimited prompt generation or social engineering; add rate limits, request context (app, location) and binding to the initiating session, and keep low-risk approvals light while adding friction only where a wrong approval is costly. (snippet) — [Authsignal](https://authsignal.com/blog/articles/push-authentication-best-practices-and-why-number-matching-alone-is-not-enough)
- Cap the number of push prompts (three is the example given) because the chance of approval rises with repetition. (snippet) — [Ping Identity](https://www.pingidentity.com/en/resources/blog/post/prevent-fraudsters-mfa-fatigue.html)

### Inferences
- Phone approval page, derived from the above: one request per screen; headline "Verb + Noun on target" (e.g. "Deploy app X to production"); who/what asked and when; exact command or diff behind a "details" disclosure; plain statement of effects and whether it can be undone; expiry countdown with deny-by-default; two buttons labelled with outcomes ("Approve deploy" / "Deny"), neither pre-selected, the safe one easiest to reach; result screen repeating the verb ("Deploy approved").
- Preventing fatigue is mostly an upstream job: classify risk so low-risk, reversible actions never reach the approver; batch or rate-limit requests; never let repeat prompts for the same action stack up.
- For the top tier, tie the approval to the request with something the approver must read (typing the target name or a short code shown at the requesting side), by analogy with number matching. This is an analogy from MFA, not a tested result for approval UIs.
- Every decision should produce an audit row (who, what, target, when, outcome, from which device), and the confirmation toast, the log entry and the button should use the same verb.
- Avoid keyboard shortcuts and swipe gestures that approve in one motion; the Dynatrace guidance to skip shortcuts on destructive confirmed actions supports this (see power-user section).

### Gaps
- No source read covers approval-queue UI specifically (ordering, grouping, bulk approve, delegation, expiry display); the phone page above is inference.
- No empirical data found on how many approvals per day cause rubber-stamping, or on typed confirmation's actual error reduction.
- The CISA fact sheet and the MFA vendor posts were not read in full; their claims are snippet-level.
- Primer's delete pattern, Elastic EUI, Supabase and Atlassian guidance on destructive actions were surfaced but not read.
- Audit-trail content requirements (what fields to log, retention, tamper evidence) were not sourced beyond the AWS article's append-only log.

## Logs, timelines and detail views: scanning text, filtering, timestamps and time zones, copyable IDs

### Takeaway
Sourced guidance here is thin: show relative time for recent events with the full absolute timestamp one hover/tap away, make the time zone explicit and consistent between the time picker and the rows, highlight search hits, and keep display options (timestamps, line numbers) in a settings control.

### Cited Findings
- GitHub Primer's relative-time component switches from relative to absolute dates past a threshold that defaults to 30 days, and by default attaches the full timestamp as a title/tooltip; time-zone name display is configurable. (read; component overview only, guidelines page not read) — [GitHub Primer, RelativeTime](https://primer.style/product/components/relative-time/)
- A GitLab issue documents the failure mode of a time picker in local time while log rows show UTC, forcing manual conversion; it notes a competing tool offers a UTC/local toggle button. (snippet) — [GitLab issue 214108](https://gitlab.com/gitlab-org/gitlab/-/issues/214108)
- Log tools commonly let the user switch between local time and UTC (one also offers the log creator's zone). (snippet) — [Genesys Log Viewer](https://help.genesys.com/cic/mergedprojects/wh_lv/desktop/synchronize_timestamps_for_a_time_zone.htm); [Rapid7](https://rapid7.com/blog/post/2013/05/06/switching-between-utc-and-local-time)
- PatternFly's log viewer puts display options such as timestamps and line numbers behind a toolbar settings control, highlights search results, and guards "clear log" with a popover. (snippet) — [PatternFly, Log viewer design guidelines](https://patternfly.org/extensions/log-viewer/design-guidelines)
- Highlight search matches within rows. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- For records with more detail than a row holds, a non-modal side panel keeps the list visible for reference. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Active filters need a clear visible indicator. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Infinite scroll makes refinding items hard and hides how much there is; pagination gives landmarks. (read) — [NN/g, Infinite Scrolling](https://www.nngroup.com/articles/infinite-scrolling-tips/)

### Inferences
- Audit log viewer defaults: newest first; columns time, actor, action, target, outcome; filters for each of those plus a date range, shown as removable chips; click a row for a side panel with the full payload; pagination or "Load more" with a count.
- Timestamps: relative for recent items ("3 min ago") with exact time on hover/tap; in logs, where order and correlation matter, show absolute time to the second in a tabular/monospace face; state the zone once in the column header ("Time (UTC)" or the local zone name) and use the same zone in the range picker.
- IDs, hashes and commands: monospace, truncated in the middle if long, with a one-tap copy button and a brief "Copied" confirmation; make them links when a detail page exists. No source read covers this; it is common practice only.
- Long text (stack traces, command output): fixed-width, wrap toggle, collapsed by default beyond a few lines with an explicit "show all", level/severity shown with a word plus colour per the status rules.

### Gaps
- No authoritative source was read on copyable IDs, ID truncation, log-line density, severity colouring in logs, or audit-log filter conventions; the search returned nothing specific.
- Primer's relative-time guidelines and accessibility pages were not read; Atlassian's and other date/time guidance was not consulted.
- No sourced rule on UTC vs local as the default; sources only show that both are offered and that mixing them in one view is a reported problem.
- Timeline/activity-feed design (grouping by day, collapsing repeats) was not researched.

## Power-user efficiency: keyboard shortcuts, command palettes, saved views, density preferences

### Takeaway
Give shortcuts to actions done many times an hour, keep to conventions (Ctrl/Cmd+K for the palette, ? for the shortcut list), make every shortcut discoverable in tooltips and menus, and leave destructive confirmed actions without one. Persist each user's columns, density and views.

### Cited Findings
- Give shortcuts to repeat-heavy tasks (filtering a table, stepping through log lines) and to "flow breakers" that force a reach for the mouse; test: would I still use the mouse if I did this 50 times an hour? Skip shortcuts for once-per-session functions, for destructive actions that need confirmation, and on mobile views. (read) — [Dynatrace Developer, Plan keyboard shortcuts](https://developer.dynatrace.com/develop/guides/keyboard-shortcuts/plan-keyboard-shortcuts/)
- Do not override universal shortcuts (copy, paste, undo, find); use Cmd on macOS and Ctrl elsewhere; reserve Ctrl/Cmd+K for the command palette and Shift+/ (?) for a keyboard-shortcut overlay; keep the same action on the same keys everywhere. (read) — [Dynatrace Developer](https://developer.dynatrace.com/develop/guides/keyboard-shortcuts/plan-keyboard-shortcuts/)
- Discoverability: show shortcuts in tooltips (on keyboard focus as well as hover), right-aligned in menus, in a searchable cheat-sheet, and next to matching results in the command palette. Every feature must be reachable by keyboard alone. (read) — [Dynatrace Developer](https://developer.dynatrace.com/develop/guides/keyboard-shortcuts/plan-keyboard-shortcuts/)
- A command palette should become the single, reflexive way to reach any action. (snippet) — [Superhuman, How to build a remarkable command palette](https://blog.superhuman.com/how-to-build-a-remarkable-command-palette/)
- One product exposes users' saved views in its Cmd/Ctrl+K menu alongside product areas and settings. (snippet) — [CloudZero](https://www.cloudzero.com/blog/shipped-shortcuts/)
- One analytics UI uses single-key shortcuts that are disabled while a page element has focus. (snippet) — [Atoti UI keyboard shortcuts](https://docs.activeviam.com/data-visualization/atoti-ui/5.2/user-guide/navigate-atoti-ui/keyboard-shortcuts.md)
- Persist column and density choices per session or account, with a reset to default; put the density switch outside the table as an icon control. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Let users show/hide/reorder columns with an indicator when some are hidden. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)

### Inferences
- Minimum power-user kit for a small admin tool: `/` or Ctrl/Cmd+K to search/jump, `?` for the shortcut list, j/k or arrows to move through rows, Enter to open; filter and sort state kept in the URL so a "saved view" is just a bookmarkable link.
- Single-letter shortcuts must be inactive while a text field has focus (as in the Atoti example) to avoid firing during typing.
- Approve/deny should not get a one-key shortcut, per the "no shortcuts on destructive confirmed actions" rule.

### Gaps
- No authoritative guidance found on saved-view design (naming, sharing, defaults, ranking in a palette); the search found only product examples.
- Conflicts between app shortcuts and browser, OS or screen-reader keys were not covered by the page read.
- No evidence found on how much command palettes or density options are actually used in internal tools.
- Primer, Atlassian and Linear/Superhuman write-ups on palettes were not read in full.

## What makes admin tools feel trustworthy and calm vs cluttered and alarming

### Takeaway
No source read addresses "calm" directly; the sourced building blocks are restraint (status and warnings only where action is needed), specificity (say exactly what will happen, to what), consistency (same verb in button, toast and log), and recoverability (undo, clear errors that keep context).

### Cited Findings
- Use status indicators only when the user must act or the status matters, otherwise plain text; more than five or six on screen overwhelms. (read) — [IBM Carbon, Status indicators](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- Frequent confirmations lose their force; reserve them for serious cases. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Danger zones should hold only truly critical actions and be visually separated from normal settings. (read) — [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Undo reduces user anxiety. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- State irreversibility only when it is true; show API failures in plain wording, never a raw error object, and keep the dialog open for retry; success message reuses the button's verb. (read) — [Vercel Geist](https://vercel.com/geist/destructive-action-modal)
- Dashboards should let users grasp key information with minimal interaction and effort. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)
- Use rules, fills and borders sparingly in tables; let alignment and whitespace do the structuring. (read) — [A List Apart](https://alistapart.com/article/web-typography-tables/)
- Skeleton states rather than spinners for expected loads. (read) — [IBM Carbon, Data table](https://carbondesignsystem.com/components/data-table/usage/)

### Inferences
- Calm = a mostly neutral screen where colour and motion are reserved for exceptions; alarming = red and warning icons used for routine things, so real problems cannot stand out.
- Trust comes from the interface being checkable: exact names, counts, times with zones, copyable IDs, a visible record of who did what, and results that match what the button said.
- Density is not the same as clutter: a dense table with consistent alignment and few rules reads calmly; a sparse page with many badges, cards and competing colours does not.
- Show freshness ("updated 12s ago", or a clear "stale/offline" state) so operators know whether to believe the screen. Not sourced.

### Gaps
- No research or design-system guidance was found that defines or measures "calm" or "trustworthy" for admin tools; this section is assembled from adjacent rules.
- Empty, loading, stale-data and error states in operator consoles were not researched beyond the skeleton and error notes above.

## Common mistakes in internal tools

### Takeaway
The recurring mistakes are generic confirmations, colour-only status, misaligned or over-ruled tables with too many default columns, hover-only actions, infinite scroll on lookup data, and charts that encode quantity with angle, area or colour.

### Cited Findings
- "Are you sure?" with Yes/No buttons gives the user nothing to evaluate. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/); [Smashing Magazine](https://www.smashingmagazine.com/2024/09/how-manage-dangerous-actions-user-interfaces)
- Confirming routine actions until users click through on autopilot. (read) — [NN/g, Confirmation Dialogs](https://www.nngroup.com/articles/confirmation-dialog/)
- Generic confirm labels ("Confirm", "OK", "Continue", bare "Delete"). (read) — [Vercel Geist](https://vercel.com/geist/destructive-action-modal)
- Center-aligned cells, headers not aligned with their column, column name repeated in every cell, heavy dark separators, zebra stripes clashing with state colours, bottom-aligned multi-line text, too many default columns. (read) — [Pencil & Paper](https://www.pencilandpaper.io/articles/ux-pattern-analysis-enterprise-data-tables)
- Auto-generated IDs as the first column instead of a human-readable identifier; modal popups for deep row editing that hide neighbouring records; many unlabeled or hover-hidden row actions. (read) — [NN/g, Data Tables](https://www.nngroup.com/articles/data-tables/)
- Nesting tables inside tables or small containers. (read) — [IBM Carbon, Data table](https://carbondesignsystem.com/components/data-table/usage/)
- On mobile: unsignposted horizontal scroll, headers that scroll away, forced rotation, comparisons that depend on memory. (read) — [NN/g, Mobile Tables](https://www.nngroup.com/articles/mobile-tables/)
- Infinite scroll where users need to find or compare specific items. (read) — [NN/g, Infinite Scrolling](https://www.nngroup.com/articles/infinite-scrolling-tips/)
- 3D charts, pie/donut for anything but one dominant share, radial gauges, colour as the only carrier of quantity or category. (read) — [NN/g, Dashboards](https://www.nngroup.com/articles/dashboards-preattentive/)
- Status shown by colour alone, or the same shape reused in different colours. (read) — [IBM Carbon, Status indicators](https://carbondesignsystem.com/patterns/status-indicator-pattern/)
- A time-range picker in one zone and row timestamps in another. (snippet) — [GitLab issue 214108](https://gitlab.com/gitlab-org/gitlab/-/issues/214108)
- Shortcuts on destructive actions; overriding universal shortcuts. (read) — [Dynatrace Developer](https://developer.dynatrace.com/develop/guides/keyboard-shortcuts/plan-keyboard-shortcuts/)

### Inferences
- A short pre-merge checklist for an agent-built admin page: numbers right-aligned with tabular figures; every status has a word; every dangerous button names its action and target; no hover-only controls on touch; filters visible when active; timestamps carry a zone; lists paginate; nothing is red unless it needs action.

### Gaps
- No source read lists mistakes specific to internal tools as a class (e.g. exposing raw database fields, missing permissions feedback, no empty states); the list above is collected from general data-UI guidance.
- Stephen Few's pitfalls list, the most direct source for dashboard mistakes, could not be read.
