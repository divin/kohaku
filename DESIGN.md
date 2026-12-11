# Kohaku — design philosophy

**Kohaku** (琥珀, *amber*) is the shared design language for the Zola-based
frontends: **warm surfaces, ink text, one ember accent.** Editorial calm —
the feel of paper and a woodblock print's vermillion — readable on a dashboard
as well as a landing page.

## Principles

### 1. Paper, not plastic

Backgrounds and surfaces are warm neutrals, never pure black or pure white.
Light themes feel like paper (`#faf7f2`); dark themes feel like warm coal
(`#242121`), never blue-black. Text is ink, not gray-on-gray.

### 2. One ember

A single accent hue family — ember/terracotta — carries every interactive and
highlight moment: links, primary buttons, badges, active states, section
headings. The accent is **luminance-shifted per theme**, not hue-shifted:

| Theme | Accent | Where |
|---|---|---|
| `paper` | `#b4552d` | dark enough for AA contrast on light backgrounds |
| `dusk` | `#e86a38` | brighter for the mid-dark |
| `coal` | `#f05a28` | the full ember, for deep dark |

Hover/active are the adjacent steps of the same ramp (`--accent-hover`,
`--accent-active`). Soft highlight surfaces use `--accent-soft`.

Derived status colors (ok / error / warn) follow the same rule: desaturated,
warm-leaning, luminance-adjusted per theme.

### 3. Semantic tokens only

Components never reference a hex value. Everything goes through semantic
custom properties: `--bg`, `--surface`, `--border`, `--ink`, `--muted`,
`--accent*`, `--ok`, `--error`, `--warn`, `--focus-ring`, plus theme-neutral
`--space-*`, `--radius-*`, `--text-*`, `--font-*`.

A theme is just a re-assignment of the same token names — no component code
changes.

### 4. Three standard themes, one switch

Selection is a single attribute, matching what tana and divingavran already
do:

```html
<html data-theme="dusk">
```

- `paper` — warm light (default; tenkatsu's palette)
- `dusk` — warm mid-dark, the deliberate middle between paper and coal
- `coal` — deep warm dark (divingavran's palette)

Projects pick one as their default; user-switchable theme toggles are
optional per project.

### 5. Type: system-first, serif-capable

The default voice is the system UI sans. An editorial project overrides
`--font-display` (and optionally `--font-body`) with the serif stack — that is
how tenkatsu keeps its Mincho character without its own CSS. Headings use a
`clamp()`-based scale; body line-height is 1.6.

### 6. Skeleton discipline

Every page uses the same skeleton — `.page` wrapper, `.skip-link`,
`.site-header`, centered `main` (max-width 60rem), `.site-footer` — so
components and layouts are portable between projects.

## Themes in one glance

| Token | `paper` | `dusk` | `coal` |
|---|---|---|---|
| `--bg` | `#faf7f2` | `#282320` | `#242121` |
| `--surface` | `#ffffff` | `#332d29` | `#3f3d3d` |
| `--border` | `#e2dcd3` | `#4a413b` | `#57524e` |
| `--ink` | `#2b2b2b` | `#e8e2da` | `#e6e1df` |
| `--muted` | `#6f6a63` | `#a29890` | `#9c9593` |
| `--accent` | `#b4552d` | `#e86a38` | `#f05a28` |
| `--accent-hover` | `#9a4824` | `#f27c4c` | `#ff7447` |
| `--accent-active` | `#833e22` | `#d55c2c` | `#d94d20` |
| `--accent-contrast` | `#ffffff` | `#1c110a` | `#241210` |
| `--accent-soft` | `#f3e3da` | `#3a2b22` | `#3a271e` |
| `--ok` | `#3d7a4f` | `#6fbf82` | `#7cb87a` |
| `--error` | `#a33a2a` | `#e0665a` | `#e0665a` |
| `--warn` | `#8a6a1f` | `#d9a441` | `#d9a441` |
| `--focus-ring` | `#bd8c29` | `#f2c879` | `#f2c879` |

Non-color tokens (spacing, radii, type scale, fonts) are theme-independent and
defined once in `sass/_tokens.scss`.

## Component vocabulary

A deliberate set — the standardized components every frontend in the family
shares, shipped with the theme (`templates/` + `sass/kohaku/`), documented
with canonical markup in the demo style guide:

- **`.button`** — `--primary` (solid ember), `--ghost` (outlined),
  `--danger` (outlined error)
- **`.input`, `.select`, `.textarea`, `.field`, `.form-actions`** — form
  controls, their label wrapper, and the action row
- **`.card`** + **`.card-title`** — the pane/dashboard-card unit
- **`.badge`**, **`.alert--error`, `.alert--ok`**
- **`.site-header`, `.brand`, `.site-nav`, `.site-footer`** — site chrome
- **`.topbar`, `.bottom-nav`** — SPA app-shell chrome (alternative chrome)
- **`.theme-field`, `.theme-switch`** — the one canonical theme switcher
- **`.page-header`, `.eyebrow`, `.subtitle`** — page intros
- **`.state`** — `--loading`, `--empty`, `--error` result states
- **`.tabs`, `.tab`, `.tab--active`, `.tabs-separator`** — tab rows
- **`.chips`, `.chip`, `.chip-control`, `.chip-label`** — filter chips
- **`.pagination`, `.page-indicator`** — page controls
- **`.activity-grid`** (+ levels, legend) — the GitHub-style activity grid
- **`.skip-link`, `.visually-hidden`, `.muted`** — accessibility & text helpers

Anything more specific stays in the project that needs it — but consumes
these classes and the tokens.

## Naming rules

- Tokens: `--<meaning>` — short, no `color-` prefix (`--bg`, not `--color-bg`)
- Components: single kebab class; variants as `&--variant` (BEM-lite)
- No abbreviations; a novice reader should be able to guess what a class does
