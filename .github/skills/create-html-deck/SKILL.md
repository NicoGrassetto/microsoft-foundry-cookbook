---
name: create-html-deck
description: Create or update self-contained HTML presentation decks in decks/<deck-name>/ using exactly index.html, style.css, and script.js, styled with the Microsoft Foundry (ai.azure.com/home) palette, typography, components, and inline SVG icons.
---

# Create an HTML deck

Use this skill when creating or modifying an HTML presentation in this repository.

## Required layout

```text
decks/<deck-name>/
  index.html
  style.css
  script.js
```

These are the only allowed files and there must be no subdirectories inside a
deck. Use a descriptive kebab-case deck name. The JavaScript filename is
`script.js`, not `scipt.js`.

## Workflow

1. Establish the topic, audience, and intended takeaway. Ask for missing
   information rather than inventing the subject.
2. Read relevant existing decks and repository instructions before editing.
   Verify changing technical information against primary sources. Cite sources
   with hyperlinks and an access date; label previews and unresolved source
   inconsistencies. Do not present illustrative code as tested integration code.
3. Build a clear narrative: what it is, why it matters, how it fits into the
   developer workflow, how to start, constraints, and the final takeaway.
4. Author semantic slide sections in `index.html`; put all styling in
   `style.css` and behavior in `script.js`. Link `./style.css` and load
   `./script.js` with `defer`. Do not use inline styles or inline event handlers.
5. Apply the Microsoft Foundry design system below (extracted from
   `https://ai.azure.com/home`). Use native browser features only. Do not add
   dependencies, build output, frameworks, CDNs, remote `@font-face` URLs,
   external image files, or runtime network requests. Use CSS and inline SVG for
   icons, diagrams, and backdrops; ordinary source hyperlinks are allowed.
6. Provide labeled previous/next controls, arrow-key navigation, Home/End
   navigation, a slide counter, a visible focus indicator, and URL hashes for
   direct slide links. Do not intercept keyboard input in interactive fields.
   Keep inactive slides out of the accessibility tree. Without JavaScript, the
   content must remain readable.
7. Support narrow screens and reduced motion. Provide print CSS that switches to
   the Foundry light theme tokens, shows all slides, hides presentation
   controls, and separates slides into pages.
8. Validate the exact three-file layout, local references, JavaScript syntax,
   slide navigation and boundaries, hash links, keyboard controls, responsive
   overflow, and print visibility. Use available browser tooling; report any
   validation that could not be completed. Keep temporary checks outside the deck
   and remove temporary files you create.

## Microsoft Foundry design system (`ai.azure.com/home`)

Decks default to Microsoft Foundry's **Dark** theme (`#0F0F0F` obsidian canvas,
Foundry violet actions, warm peach-to-lavender hero & icon gradients, solid +
dashed editorial grid lines, pill buttons, and `Aptos` typography) and switch to
Foundry's **Light** theme tokens in `@media print` (or an optional light mode).

### Color palette & CSS tokens

Define these tokens in `:root` (Dark default) and override them in `@media print`
(Light theme):

```css
:root {
  color-scheme: dark;

  /* Surfaces (Dark theme — Foundry Fluent / nextGen elevation scale) */
  --bg-deep: #000000;          /* NeutralBackground6 */
  --bg-canvas: #0f0f0f;        /* NeutralBackground4 — page canvas */
  --bg-recessed: #141414;      /* NeutralBackground3 — hero media, code blocks, wells */
  --bg-surface: #1a1a1a;       /* NeutralBackground2 — footer, outline buttons, command bars */
  --bg-card: #1f1f1f;          /* NeutralBackground1 — elevated cards & panels */
  --bg-card-elevated: #333333; /* NeutralCardBackground — hover/raised cards */
  --bg-brand-subtle: #1a1326;  /* BrandBackground2 — deep violet tint surface */

  /* Foregrounds (all >= WCAG AA on #0F0F0F and #1F1F1F) */
  --fg-1: #ffffff;             /* Primary headings, KPIs, emphasis */
  --fg-2: #d6d6d6;             /* Body copy, brand lockup */
  --fg-3: #adadad;             /* Muted labels, nav links, captions, stat labels */
  --fg-4: #999999;             /* Secondary metadata */
  --fg-disabled: #5c5c5c;

  /* Strokes & grid rules */
  --stroke-1: #666666;         /* Primary border, solid/dashed editorial grid lines */
  --stroke-2: #525252;         /* Secondary dividers */
  --stroke-3: #3d3d3d;         /* Subtle card/table dividers */
  --stroke-alpha: rgba(255, 255, 255, 0.1);
  --stroke-focus: #ffffff;     /* High-contrast keyboard focus ring */

  /* Foundry Brand Violet ramp */
  --brand-bg: #643fb2;         /* Primary pill button fill (7.25:1 with #FFF) */
  --brand-bg-hover: #8251ee;   /* Hover fill & primary light accent (4.82:1 with #FFF) */
  --brand-bg-selected: #553695;
  --brand-bg-pressed: #38255e;
  --brand-fg-1: #a175f3;       /* Accent text / eyebrows */
  --brand-fg-2: #af86f5;       /* Soft accent highlight */
  --brand-link: #c9aaf9;       /* Inline links & code highlights (8.3:1+ on cards) */
  --brand-compound: #9263f1;   /* Active indicator, brand strokes */
  --brand-stroke-2: #472e79;   /* Subtle brand pill/badge border */

  /* Signature Foundry Gradients & Glows */
  --gradient-foundry: linear-gradient(135deg, #fab99a 0%, #a87cf2 85%);
  --gradient-viz: linear-gradient(90deg, #3bbaff 0%, #f393eb 57%, #8251ee 90%);
  --viz-track: #424242;
  --glow-hero: 14px 24px 70px rgba(168, 124, 242, 0.55), 8px 14px 40px rgba(250, 185, 154, 0.45);

  /* Semantic status tokens */
  --status-success-bg: #052505;
  --status-success-fg: #54b054;
  --status-success-stroke: #107c10;
  --status-warning-bg: #4a1e04;
  --status-warning-fg: #faa06b;
  --status-warning-stroke: #f7630c;
  --status-danger-bg: #3b0509;
  --status-danger-fg: #dc626d;
  --status-danger-stroke: #c50f1f;

  /* Typography (local-first; never load remote web fonts) */
  --font-base: "Aptos", "Segoe UI Variable", "Segoe UI", -apple-system, BlinkMacSystemFont, sans-serif;
  --font-mono: "Aptos Mono", "Cascadia Code", Menlo, Monaco, Consolas, monospace;

  /* Spacing & radii (Fluent / Foundry scale) */
  --space-xs: 4px;
  --space-s: 8px;
  --space-m: 12px;
  --space-l: 16px;
  --space-xl: 20px;
  --space-xxl: 24px;
  --space-xxxl: 32px;
  --space-xxxxl: 40px;

  --radius-m: 4px;
  --radius-l: 6px;             /* Icon tiles, command bar */
  --radius-xl: 8px;            /* Standard cards, code blocks */
  --radius-xxl: 12px;          /* Hero showcase frame, trust/preview cards */
  --radius-pill: 10000px;      /* Pill buttons, tags, nav badges, play button */

  /* Elevation & motion */
  --shadow-4: 0 0 2px rgba(0, 0, 0, 0.24), 0 2px 4px rgba(0, 0, 0, 0.28);
  --shadow-16: 0 0 2px rgba(0, 0, 0, 0.24), 0 8px 16px rgba(0, 0, 0, 0.28);
  --ease-foundry: cubic-bezier(0.33, 0, 0.67, 1);
  --duration-fast: 150ms;
  --duration-normal: 200ms;
}
```

For `@media print` (and optional light slides), use Foundry's extracted Light
theme tokens:

```css
@media print {
  :root {
    color-scheme: light;
    --bg-canvas: #ffffff;
    --bg-recessed: #f5f5f5;
    --bg-surface: #fafafa;
    --bg-card: #f5f5f5;
    --bg-brand-subtle: #e1cefc;
    --fg-1: #242424;
    --fg-2: #424242;
    --fg-3: #616161;
    --fg-4: #707070;
    --stroke-1: #d1d1d1;
    --stroke-2: #e0e0e0;
    --stroke-3: #e0e0e0;
    --brand-bg: #643fb2;
    --brand-fg-1: #643fb2;
    --brand-link: #643fb2;
    --brand-compound: #8251ee;
    --status-success-bg: #f1faf1;
    --status-success-fg: #0e700e;
    --status-warning-bg: #fff9f5;
    --status-warning-fg: #bc4b09;
    --status-danger-bg: #fdf3f4;
    --status-danger-fg: #b10e1c;
    --glow-hero: none;
  }
}
```

### Typography scale & hierarchy

Foundry's typography relies on **Aptos** (regular `400` and semibold `600`) and
**Aptos Mono** (`400` / `600`). Avoid heavy `800`/`900` weights; let size,
spacing, and `#FFFFFF` vs. `#D6D6D6`/`#ADADAD` value contrast carry hierarchy.

| Role | Size / Line-height | Weight | Color token |
| --- | --- | --- | --- |
| Hero `h1` | `clamp(40px, 4.6vw, 60px)` / `1.04`, `text-wrap: balance` | `600` | `--fg-1` |
| Slide `h2` | `clamp(28px, 3.2vw, 40px)` / `1.2` | `600` | `--fg-1` |
| Large card `h3` | `20px` / `28px` | `600` | `--fg-1` |
| Compact grid `h3` | `14px–16px` / `20px–22px` | `600` | `--fg-1` |
| Lead / body | `16px` / `24px` (dense cards: `14px` / `20px`) | `400` | `--fg-2` |
| Stat KPI value | `40px` / `44px` | `600` | `--fg-1` |
| Stat KPI label | `16px` / `20px` | `600` | `--fg-3` |
| Eyebrow / nav / caption | `12px–14px` / `16px–20px` | `400–600` | `--brand-fg-1` or `--fg-3` |
| Code / CLI | `13px–14px` / `1.6` (`--font-mono`) | `400` | `--fg-2` + `--brand-link` |

### Signature component & layout patterns

1. **Minimal `48px` top bar**: Transparent or `#0F0F0F` header with left brand
   lockup (`14px`, weight `400`, `--fg-2` with a crisp `20×20` monochrome inline
   SVG icon), muted right-aligned metadata (`--fg-3`, hovering to `--fg-1`), and
   an optional rounded pill badge (`--radius-pill`, `--brand-bg` or
   `--bg-brand-subtle` with `--brand-stroke-2` border).
2. **Subtle dot-grid backdrop (cover & closing slides)**: Reproduce Foundry's
   hero/CTA dotted canvas in pure CSS (no `<canvas>` or image assets) using a
   soft radial violet wash over a `24px` dot matrix, disabled in `@media print`:
   ```css
   .dot-grid {
     background-color: var(--bg-canvas);
     background-image:
       radial-gradient(circle at 75% 45%, rgba(168, 124, 242, 0.14), transparent 55%),
       radial-gradient(circle, rgba(168, 124, 242, 0.24) 1px, transparent 1px);
     background-size: 100% 100%, 24px 24px;
   }
   ```
3. **Hero showcase frame**: A `#141414` (`--bg-recessed`) visual/diagram panel
   with `border-radius: var(--radius-xxl)` and soft ambient `var(--glow-hero)`
   shadow (contain overflow so the glow never causes horizontal scrolling). For
   a crisp `2px` gradient border without stacking-context bugs, use dual
   background clips:
   ```css
   .hero-frame {
     border: 2px solid transparent;
     border-radius: var(--radius-xxl);
     background:
       linear-gradient(var(--bg-recessed), var(--bg-recessed)) padding-box,
       var(--gradient-foundry) border-box;
     box-shadow: var(--glow-hero);
   }
   ```
   For `ai.azure.com/home`'s thicker gradient bezel around a dark media/diagram
   well, apply `background: var(--gradient-foundry); padding: var(--space-l);`
   to the outer frame and `background: var(--bg-recessed); border-radius: var(--radius-xl);`
   to the inner container.
4. **Pill buttons & presentation controls**: Use `border-radius: var(--radius-pill)`
   and weight `600`:
   - Primary action: `background: var(--brand-bg); color: var(--fg-1)` (`hover: var(--brand-bg-hover)`).
   - Secondary / outline action (including prev/next slide buttons):
     `background: var(--bg-surface); border: 1px solid var(--stroke-1); color: var(--fg-1)`
     (`hover: background var(--bg-card-elevated)`).
   - Focus ring: `outline: 2px solid var(--stroke-focus); outline-offset: 2px`.
5. **Bordered editorial feature grid**: For 2–4 column capability, tool, or
   constraint matrices, draw `1px solid var(--stroke-1)` top and bottom rules
   with `1px dashed var(--stroke-1)` vertical dividers between columns (collapsing
   to horizontal rules on narrow viewports). Place a `20×20` gradient-filled
   inline SVG icon beside or above each item's `h3` and concise body copy.
6. **Filled surface cards**: Pair `#1F1F1F` (`--bg-card`) copy blocks with
   `#141414` (`--bg-recessed`) diagram or code wells, `border-radius: var(--radius-xl)`
   (or `--radius-xxl` for large feature containers), and `1px solid var(--stroke-3)`
   hairlines.
7. **Metrics / KPI strip**: 3–4 columns bounded by solid top/bottom
   `--stroke-1` rules and dashed vertical dividers, optionally topped by compact
   inline SVG sparklines, arcs, bars, or rings stroked with `#3BBAFF → #F393EB → #8251EE`
   over `#424242` tracks and `#FFFFFF` endpoint dots.
8. **Code & CLI blocks**: Outer `#141414` frame (`--radius-xl`, `1px solid var(--stroke-3)`),
   `#1F1F1F` label bar (`12px`, `--fg-3`), `#1A1A1A` command bar when showing
   single-line CLI commands, and `--font-mono` with `--brand-link` highlights.

### Inline SVG icon system

`ai.azure.com/home` uses **Fluent UI System Icons** (MIT-licensed, `20×20`
geometry, clean rounded caps) rendered as inline `<svg>` elements. Feature icons
are filled with the signature `#FAB99A → #A87CF2` linear gradient; UI chrome
icons inherit `currentColor`.

Include one hidden gradient-definitions `<svg>` near the start of `<body>`:

```html
<svg class="svg-defs" width="0" height="0" aria-hidden="true" focusable="false">
  <defs>
    <linearGradient id="foundry-icon-gradient" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#fab99a" />
      <stop offset="85%" stop-color="#a87cf2" />
    </linearGradient>
    <linearGradient id="foundry-viz-gradient" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#3bbaff" />
      <stop offset="57%" stop-color="#f393eb" />
      <stop offset="90%" stop-color="#8251ee" />
    </linearGradient>
  </defs>
</svg>
```

Style icons via CSS classes (never inline `style="..."` attributes):

```css
.svg-defs { position: absolute; width: 0; height: 0; overflow: hidden; }
.icon { width: 20px; height: 20px; flex-shrink: 0; fill: currentColor; }
.icon-sm { width: 14px; height: 14px; }
.icon-gradient { fill: url(#foundry-icon-gradient); }
@media print { .icon-gradient { fill: var(--brand-fg-1); } }
```

Use `aria-hidden="true"` on decorative icons accompanied by visible text; add
`role="img"` and `aria-label="..."` only when an icon conveys standalone meaning.

#### Reusable Fluent inline SVG paths (extracted from `ai.azure.com/home`)

All icons below use `viewBox="0 0 20 20"` unless noted otherwise (wrap each
`<path d="..." />` in `<svg class="icon ..." viewBox="0 0 20 20" aria-hidden="true">`).

| Icon | Role / Usage | `viewBox` | `<path d="...">` |
| --- | --- | --- | --- |
| **Link / Workflows** | Integrations, connectors, APIs | `0 0 20 20` | `M1 8a4 4 0 0 1 4-4h6a4 4 0 0 1 0 8H9.75a.75.75 0 0 1 0-1.5H11a2.5 2.5 0 0 0 0-5H5a2.5 2.5 0 0 0-.74 4.89c-.15.47-.25.97-.26 1.48A4 4 0 0 1 1 8Zm15 .13c-.01.51-.1 1.01-.26 1.48A2.5 2.5 0 0 1 15 14.5H9a2.5 2.5 0 0 1 0-5h1.25a.75.75 0 0 0 0-1.5H9a4 4 0 1 0 0 8h6a4 4 0 0 0 1-7.87Z` |
| **Code / Hosted** | Hosted agents, runtimes, SDKs | `0 0 20 20` | `M9.08 18a3 3 0 0 0 .67-1.24l3.4-12.75V4c.07-.2 0-.53-.31-.6-.36-.09-.55.09-.64.28a1 1 0 0 0-.02.07L8.78 16.5a2.02 2.02 0 0 1-3.65.56l-3.86-6.13a1.75 1.75 0 0 1 0-1.86L5.2 2.82C5.53 2.3 6.09 2 6.69 2h4.23a3 3 0 0 0-.67 1.24l-3.4 12.75V16c-.07.2 0 .53.31.6.36.09.55-.09.63-.28a1 1 0 0 0 .03-.07l3.4-12.76a2.01 2.01 0 0 1 3.64-.55l3.93 6.3c.29.47.29 1.05 0 1.52l-4 6.42c-.32.5-.88.82-1.48.82H9.08Z` |
| **Cubes / Multi-agent** | Orchestration, workflows, pipelines | `0 0 20 20` | `M13.58 2.38a3 3 0 0 0-2.16 0L7.96 3.7A1.5 1.5 0 0 0 7 5.1v1.1a4 4 0 0 1 1.94.23l3.46 1.34A2.5 2.5 0 0 1 14 10.1v4.78c0 .2-.03.4-.07.6l3.1-1.2c.59-.22.97-.78.97-1.4V5.1a1.5 1.5 0 0 0-.96-1.4l-3.46-1.33Zm1.87 2.15a.5.5 0 1 1 .35.94l-2.76 1.06a1.5 1.5 0 0 1-1.08 0L9.2 5.47a.5.5 0 0 1 .35-.94l2.77 1.07a.5.5 0 0 0 .36 0l2.77-1.07ZM6.42 7.38a3 3 0 0 1 2.16 0l3.46 1.33c.58.22.96.78.96 1.4v4.78a1.5 1.5 0 0 1-.96 1.4l-3.46 1.33a3 3 0 0 1-2.16 0l-3.46-1.33a1.5 1.5 0 0 1-.96-1.4V10.1c0-.62.38-1.18.96-1.4l3.46-1.33Zm4.67 2.91a.5.5 0 0 0-.64-.28L7.5 11.14 4.55 10a.5.5 0 1 0-.35.93L7 12.02v2.49a.5.5 0 0 0 1 0V12l2.8-1.07a.5.5 0 0 0 .3-.65Z` |
| **Tools / Wrench** | Developer tools, utilities, setup | `0 0 20 20` | `M17 12v-1.5c0-.11-.03-.2-.07-.27a.37.37 0 0 0-.17-.15.87.87 0 0 0-.24-.06 2.08 2.08 0 0 0-.25-.02H16V5.12l.13-.24.17-.32.14-.32c.04-.1.06-.18.06-.24s-.03-.17-.07-.32a7.43 7.43 0 0 0-.34-1c-.05-.15-.1-.26-.11-.34a.57.57 0 0 0-.2-.25.47.47 0 0 0-.28-.09h-2c-.1 0-.2.04-.3.1a.46.46 0 0 0-.18.24 13.58 13.58 0 0 1-.3.86 43.7 43.7 0 0 0-.22.8c0 .07.02.16.06.25a7.72 7.72 0 0 0 .44.87V10h-.27c-.09 0-.18 0-.26.02a.72.72 0 0 0-.24.07.44.44 0 0 0-.17.14.48.48 0 0 0-.06.27V12h5Zm0 1h-5v2.55c0 .34.07.66.2.96a2.58 2.58 0 0 0 1.35 1.3 2.47 2.47 0 0 0 1.9 0c.3-.14.57-.31.8-.53.23-.22.41-.48.55-.77.13-.3.2-.62.2-.96V13ZM5.78 2.13c.14.09.22.24.22.41V6a1 1 0 0 0 2 0V2.54a.5.5 0 0 1 .69-.46 4.5 4.5 0 0 1 .31 8.2V16a2 2 0 1 1-4 0v-5.72a4.5 4.5 0 0 1 .31-8.2.5.5 0 0 1 .47.05Z` |
| **Plug / Protocol** | MCP, endpoints, external services | `0 0 20 20` | `M17.78 3.28a.75.75 0 0 0-1.06-1.06l-2.45 2.45a4.04 4.04 0 0 0-5.12.48l-.3.3a1.49 1.49 0 0 0 0 2.1l3.6 3.6c.58.59 1.52.59 2.1 0l.3-.3a4.04 4.04 0 0 0 .48-5.12l2.45-2.45ZM7.55 8.85a1.49 1.49 0 0 0-2.1 0l-.3.3a4.04 4.04 0 0 0-.48 5.12l-2.45 2.45a.75.75 0 1 0 1.06 1.06l2.45-2.45a4.04 4.04 0 0 0 5.12-.48l.3-.3c.59-.58.59-1.52 0-2.1l-3.6-3.6Z` |
| **Nodes / Memory** | State, routing, knowledge graphs | `0 0 20 20` | `M5 13a3 3 0 1 1 2.96-3.5H9.5v-3c0-.83.67-1.5 1.5-1.5h1.04a3 3 0 1 1 0 1H11a.5.5 0 0 0-.5.5v7c0 .28.22.5.5.5h1.04a3 3 0 1 1 0 1H11a1.5 1.5 0 0 1-1.5-1.5v-3H7.96A3 3 0 0 1 5 13Z` |
| **Click / Deploy** | Deployment, triggers, actions | `0 0 20 20` | `M7.5 2c.28 0 .5.22.5.5v2a.5.5 0 0 1-1 0v-2c0-.28.22-.5.5-.5ZM3.61 3.61c.2-.2.51-.2.7 0l1.42 1.42a.5.5 0 1 1-.7.7L3.6 4.32a.5.5 0 0 1 0-.7Zm7.78 0c.2.2.2.51 0 .7L9.97 5.74a.5.5 0 1 1-.7-.7l1.41-1.42c.2-.2.51-.2.7 0ZM2 7.5c0-.28.22-.5.5-.5h2a.5.5 0 0 1 0 1h-2a.5.5 0 0 1-.5-.5Zm5.5.53v9.26c0 .45.54.67.85.36l2.56-2.56a2 2 0 0 1 1.42-.59h3.23a.5.5 0 0 0 .31-.9L8.31 7.65a.5.5 0 0 0-.81.4Z` |
| **Shield Checkmark** | Governance, security, guardrails | `0 0 20 20` | `M10.28 2.08a.5.5 0 0 0-.56 0 15.05 15.05 0 0 1-6.3 2.43A.5.5 0 0 0 3 5v4.5c0 3.9 2.3 6.73 6.82 8.47a.5.5 0 0 0 .36 0C14.69 16.23 17 13.39 17 9.5V5a.5.5 0 0 0-.43-.5 15.05 15.05 0 0 1-6.3-2.42Zm3.57 5.77-4 4a.5.5 0 0 1-.7 0l-2-2a.5.5 0 1 1 .7-.7l1.65 1.64 3.65-3.64a.5.5 0 0 1 .7.7Z` |
| **Flame / Trending** | Featured models, highlights | `0 0 24 24` | `M12.54 4.3c.32-.25.64-.44.93-.57.09 2.13 1.13 3.73 2.13 5.14l.27.38c1.08 1.52 2.01 2.82 2.11 4.54a6.86 6.86 0 0 1-1.33 4.83 5.43 5.43 0 0 1-4.4 1.88c-2.06 0-3.61-.53-4.7-1.42a5.83 5.83 0 0 1-1.98-3.87 5.56 5.56 0 0 1 .86-4l.32.6a2.2 2.2 0 0 0 2.9.96c1.3-.62 1.58-2.21 1.17-3.33a3.94 3.94 0 0 1-.11-2.7 5.32 5.32 0 0 1 1.83-2.45ZM6.16 9.31h-.01l-.01.02a1.94 1.94 0 0 0-.13.1c-.07.07-.18.16-.3.3-.24.24-.55.62-.83 1.12a7.06 7.06 0 0 0-.8 4.55c.27 2 1.1 3.67 2.53 4.83C8.02 21.4 9.94 22 12.25 22c2.39 0 4.3-.9 5.55-2.43a8.35 8.35 0 0 0 1.68-5.86c-.13-2.18-1.31-3.83-2.36-5.29l-.3-.42C15.68 6.4 14.78 4.9 15 2.83a.75.75 0 0 0-.75-.83c-.38 0-.82.12-1.24.3a6.82 6.82 0 0 0-3.72 3.96c-.49 1.4-.24 2.73.12 3.7.24.64-.02 1.27-.4 1.46a.7.7 0 0 1-.93-.31l-.81-1.54a.75.75 0 0 0-1.11-.25Z` |
| **Chevron Right** | Next/Prev controls (rotate `180deg` for Left) | `0 0 20 20` | `M7.65 4.15c.2-.2.5-.2.7 0l5.49 5.46c.21.22.21.57 0 .78l-5.49 5.46a.5.5 0 0 1-.7-.7L12.8 10 7.65 4.85a.5.5 0 0 1 0-.7Z` |
| **Chevron Down** | Dropdowns, accordions, disclosures | `0 0 20 20` | `M15.85 7.65c.2.2.2.5 0 .7l-5.46 5.49a.55.55 0 0 1-.78 0L4.15 8.35a.5.5 0 1 1 .7-.7L10 12.8l5.15-5.16c.2-.2.5-.2.7 0Z` |
| **Open in New Tab** | External documentation & source links | `0 0 20 20` | `M6 4a2 2 0 0 0-2 2v8c0 1.1.9 2 2 2h8a2 2 0 0 0 2-2v-2.5a.5.5 0 0 1 1 0V14a3 3 0 0 1-3 3H6a3 3 0 0 1-3-3V6a3 3 0 0 1 3-3h2.5a.5.5 0 0 1 0 1H6Zm5-.5c0-.28.22-.5.5-.5h5c.28 0 .5.22.5.5v5a.5.5 0 0 1-1 0V4.7l-4.15 4.15a.5.5 0 0 1-.7-.7L15.29 4H11.5a.5.5 0 0 1-.5-.5Z` |
| **Copy** | Code snippet headers / CLI bars | `0 0 20 20` | `M8 2a2 2 0 0 0-2 2v10c0 1.1.9 2 2 2h6a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8ZM7 4a1 1 0 0 1 1-1h6a1 1 0 0 1 1 1v10a1 1 0 0 1-1 1H8a1 1 0 0 1-1-1V4ZM4 6a2 2 0 0 1 1-1.73V14.5A2.5 2.5 0 0 0 7.5 17h6.23A2 2 0 0 1 12 18H7.5A3.5 3.5 0 0 1 4 14.5V6Z` |
| **Play** | Media/video showcase badges | `0 0 32 32` | `M12.22 4.46A3.5 3.5 0 0 0 7 7.51V24.5a3.5 3.5 0 0 0 5.23 3.04l15-8.5a3.5 3.5 0 0 0 0-6.09l-15-8.49Z` |

If additional icons are needed beyond this set, draw clean `20×20` geometric
Fluent-style inline SVGs matching the same `1.25px–1.5px` stroke/rounded-cap
proportion, or use additional MIT-licensed Fluent UI System Icon paths. Keep
masthead brand marks as lightweight inline geometric SVGs or clean text lockups
rather than linking external image files.

## Visual direction

Favor concise headlines, structured grids, inline diagrams, and short code
examples over dense paragraphs. Maintain readable contrast (at least WCAG AA)
and never communicate meaning through color alone. Adapt multi-column layouts
and editorial dashed borders cleanly for mobile (`<= 900px` and `<= 640px`)
instead of shrinking desktop slides until text is unreadable.
