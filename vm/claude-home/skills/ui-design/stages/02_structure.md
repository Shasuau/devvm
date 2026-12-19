# Stage 2: Structure

**Reads:** `docs/design/01_brief.md` only. **Writes:** `docs/design/02_structure.md`.
**Then:** continue to stage 3 (no stop).

Shape the product in words before any visuals. No layout, no colours, no component names yet:
what exists, what it is called, what connects to what, and which states each screen has.
Changing words is cheap; changing built screens is not.

## Steps

1. **Information architecture first.** List what exists, how it groups, and what each thing is
   called in the user's words. Choose the navigation pattern only after this.
2. **Breadboard** every flow that serves a top task:
   - **Places**: screens, dialogs, menus, panes.
   - **Affordances** under each place: buttons, fields, links, with their real interface copy.
   - **Connections**: where each affordance takes the user.
3. **Navigation model per surface** (defaults in `reference/defaults.md` section 6; fixed rule
   F22: navigation stays visible):
   - Web app from 840px: always-visible sidebar or top bar.
   - Phone: labelled bottom bar, 3-5 destinations, navigation only.
   - Marketing: sections ordered by the visitor's questions; core message and a low-commitment
     ask in the first screen.
   - Admin: as web app; tables are the places, a side pane is the detail.
4. **Container per place**: modal, side pane, popover, full page or inline (default D-container).
5. **Content priority per breakpoint.** For each screen, rank the content 1..n. Say what each
   window class (compact / medium / expanded) shows, stacks, moves to a second pane, or drops.
   Priority 1 is the single primary action from the brief and what it needs.
6. **State inventory per screen** (fixed rule F23). For each state write what it shows and its
   copy. Mark a state `n/a` only with a reason.
7. **Destructive actions**: for each, say reversible (undo) or irreversible (confirm) per F25.
8. Trace every affordance back to a job story. Remove what traces to none, or add it to the
   brief's not-doing list.
9. Update `STATUS.md` and go on.

## Template

```markdown
# Structure: <project>

## 1. What exists (names in the user's words)
| Thing | Contains | Called |
| --- | --- | --- |

## 2. Navigation model
| Surface | Pattern | Top-level destinations (≤ 5 on phone) | Where account/settings live |
| --- | --- | --- | --- |

## 3. Breadboards
### Flow: <top task>
<Place name>
- <affordance, with its copy> -> <place it leads to>
- <affordance> -> <place>

<Next place>
- ...

## 4. Places and containers
| Place | Container (page / pane / modal / popover / sheet) | Why |
| --- | --- | --- |

## 5. Content priority
### <Screen>
Primary action: ...
| Rank | Content | Compact (< 600) | Medium (600-839) | Expanded (≥ 840) |
| --- | --- | --- | --- | --- |
| 1 | | | | |

## 6. State inventory
### <Screen>
| State | Shows | Copy | How to force it in a check |
| --- | --- | --- | --- |
| Loading (2-10s) | | | delay the request |
| Loading (> 10s) | | | or n/a: why |
| Empty, first use | | | return an empty list |
| Empty, no results | | | filter that matches nothing |
| Error, fixable | | | invalid input |
| Error, not fixable | | | request returns 500 |
| Success | | | |
| Offline / stale | | | go offline |
| Partial | | | fail one of several requests |

## 7. Destructive actions
| Action | Reversible? | Protection (undo / confirm dialog copy) |
| --- | --- | --- |

## Assumptions
- ...
```

## Done when

- [ ] Every top task from the brief has a breadboard.
- [ ] Every screen has one primary action, a content ranking and a state inventory.
- [ ] No screen hides its main navigation at desktop widths.
- [ ] Every affordance traces to a job story.
