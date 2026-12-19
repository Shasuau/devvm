# Stage 3: Direction (the token set)

**Reads:** `docs/design/02_structure.md`, the purpose choices and "Defaults changed" in
`01_brief.md`, `reference/defaults.md`, `reference/fixed-rules.md`. **Writes:** the project's
token file and `docs/design/03_direction.md`. **Then:** stop for the user (unless unattended).

Turn the brief into a **closed** set of tokens. After this stage no new visual value is ever
invented in a component: if a screen needs one, come back here.

## Steps

1. **Pick the token format** the stack already uses: CSS custom properties (default), a
   Tailwind `@theme` block, or a theme object. One file. Record its path in `03_direction.md`.
   If the project uses a component library, change its theme tokens to the brief's values;
   shipping the library's default theme unchanged is tell T17.
2. **Three tiers**: primitives (raw values) → semantic roles (`--color-text`) → component
   tokens (`--button-height`). Components use only the last two.
3. Fill each group from the brief; where the brief is silent use the default:

   | Group | Source | Rule |
   | --- | --- | --- |
   | Spacing | D-space | One scale. Name the within-group and between-group steps (F3, F4). |
   | Type | brief + D-scale-productive / D-scale-expressive | 5-7 text styles, each a bundle: size, line height, weight, tracking. Inputs ≥ 16px (F14). |
   | Radius | brief + D-radius | 3-5 steps + `0` + `full`. Nested radii are `calc()` (F2). |
   | Colour roles | brief | Every surface role has a foreground partner; record each pair's ratio (F10, F11). |
   | Dark mode | brief + D-dark | Second mapping of the same role names; re-check every pair. |
   | Elevation | D-elevation | 3-4 levels, each with a fixed meaning. |
   | Motion | brief + D-motion | A small fixed set of durations and one or two easings; a reduced-motion override (F19). No sourced values exist: choose, and mark them `Synthesis`. |
   | Breakpoints | D-breakpoints | One set (R10). |
   | Component sizes | D-control-h, D-density | One control height per density; touch height ≥ 44, default 48 (F13). Icon size per text size (F8). |

4. **Nested radius table.** List every container → padding → inner element pairing the
   structure needs, and the resulting inner radius. Choose the radius and padding steps so the
   results are sensible (an inner radius of 0 is correct when padding ≥ outer radius).
5. **Record changed defaults**: each one from the brief's section 8, with the new value. This
   is the one chance; later stages may not change defaults.
6. **Run the checklist below.** Every fixed rule must be satisfiable using only these tokens.
7. Build one specimen page (or story) that shows every token: type styles, colour pairs with
   ratios, spacing steps, radii nested, control heights in a row, elevation, in light and
   dark. Screenshot it for the owner.
8. Summarise for the user: the fonts, the palette, the specimen screenshot, the changed
   defaults. Ask for approval. Update `STATUS.md`.

## Token file template (CSS custom properties)

Replace every `<...>` with the brief's value. Do not add tokens the product does not use.

```css
:root {
  /* spacing: default scale */
  --space-1: 4px;  --space-2: 8px;  --space-3: 12px; --space-4: 16px; --space-5: 24px;
  --space-6: 32px; --space-7: 48px; --space-8: 64px; --space-9: 96px;
  --gap-within: var(--space-2);        /* siblings in one group */
  --gap-between: var(--space-5);       /* between groups: always larger */

  /* type: families from the brief */
  --font-heading: <name>, <fallbacks>;
  --font-body: <name>, <fallbacks>;
  /* text styles (productive set shown; marketing adds 36/48/60) */
  --text-xs: 12px;  --text-xs-lh: <1.4-1.5>;
  --text-sm: 14px;  --text-sm-lh: <1.4-1.5>;
  --text-md: 16px;  --text-md-lh: <1.4-1.5>;
  --text-lg: 20px;  --text-lg-lh: <1.1-1.3>;
  --text-xl: 24px;  --text-xl-lh: <1.1-1.3>;
  --text-2xl: 32px; --text-2xl-lh: <1.1-1.3>;
  --weight-regular: <400>; --weight-strong: <600>;
  --measure: 65ch;

  /* radius: one base derives the rest */
  --radius-base: <from brief>;
  --radius-sm: <step>; --radius-md: var(--radius-base); --radius-lg: <step>;
  --radius-full: 9999px;
  /* nested: inner = max(0, outer - gap). One line per pairing in use. */
  --radius-card: var(--radius-lg);
  --card-padding: var(--space-3);
  --radius-in-card: max(0px, calc(var(--radius-card) - var(--card-padding)));

  /* colour roles: exact values from the brief */
  --color-bg: <#>;        --color-text: <#>;          /* ratio: */
  --color-surface: <#>;   --color-text-muted: <#>;    /* ratio ≥ 4.5: */
  --color-border: <#>;    --color-border-input: <#>;  /* ≥ 3:1 vs surface */
  --color-primary: <#>;   --color-on-primary: <#>;    /* ratio: */
  --color-danger: <#>;    --color-on-danger: <#>;
  --color-warning: <#>;   --color-success: <#>;
  --color-focus: <#>;                                  /* ≥ 3:1 vs adjacent */

  /* elevation: meaning is fixed */
  --shadow-1: <raised card>; --shadow-2: <menu, popover>; --shadow-3: <dialog>;

  /* motion: project-chosen (Synthesis) */
  --duration-fast: <ms>; --duration-slow: <ms>; --ease: <cubic-bezier>;

  /* sizes */
  --control-h: 40px;            /* 48px on touch layouts, 32px compact */
  --row-h: 40px;
  --target-min: 48px;           /* never under 44px on touch */
  --icon-md: 24px;              /* icon box = line height of the text beside it (16px x 1.5) */
}

@media (prefers-color-scheme: dark) {
  :root { /* same role names, second mapping; dark grey base, not pure black */ }
}
@media (prefers-reduced-motion: reduce) {
  :root { --duration-fast: 0ms; --duration-slow: 0ms; }
}
/* breakpoints (custom properties cannot be used in media queries; record them here):
   compact < 600 | medium 600-839 | expanded 840-1199 | large 1200-1599 | xl ≥ 1600 */
```

## `03_direction.md` template

```markdown
# Direction: <project>

Token file: `<path>` (single source; components hold no raw values)
Direction in one sentence: <named aesthetic, from the brief's references>

## Colour pairs
| Foreground role | Background role | Light ratio | Dark ratio | Needs | Pass |
| --- | --- | --- | --- | --- | --- |

## Text styles
| Style | Size / line height / weight | Used for |
| --- | --- | --- |

## Nested radius table
| Container (radius) | Padding/gap | Inner element | Inner radius = max(0, outer − gap) |
| --- | --- | --- | --- |

## Component sizes
| Component | Height (desktop / touch) | Padding | Radius | Text style | Icon size |
| --- | --- | --- | --- | --- | --- |

## Defaults changed (final; not reopened later)
| Default ID | Default value | This project | Why |
| --- | --- | --- | --- |

## Fixed-rule checklist
(copy the checklist below, ticked)

## Assumptions
- ...
```

## Checklist: every fixed rule is satisfiable by the tokens

- [ ] F1: every value a component will need exists as a token; no group is open-ended.
- [ ] F2: each nested pairing has a `calc()` token; no inner radius exceeds its container's.
- [ ] F3/F4: one within-group gap and a larger between-group gap are named.
- [ ] F5: one control height per density; buttons, inputs and selects all use it.
- [ ] F7: each component has one row in "Component sizes".
- [ ] F8: one icon size per text style.
- [ ] F10/F11: every colour pair is listed with its ratio, light and dark, and passes.
- [ ] F13: touch height tokens are ≥ 44px (default 48).
- [ ] F14: the input text style is ≥ 16px.
- [ ] F19: reduced-motion override present.
- [ ] Brief: fonts and colours equal the brief's exact values; nothing substituted.
- [ ] Lint: the tokens are not the component library's shipped defaults (T17).
