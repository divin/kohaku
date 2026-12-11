# Kohaku

**Kohaku (琥珀, *amber*) is a Zola theme and design system** — Sass tokens, standardized components, and canonical templates shared by the Zola-based frontends in this project family. It keeps their web UIs looking like one family: warm surfaces, ink text, and a single ember (terracotta) accent, in three switchable themes. The full design philosophy and token reference live in [DESIGN.md](DESIGN.md).

## 🏠 Projects using kohaku

- [divingavran.com](https://github.com/divin/divingavran) — personal website
- [guai](https://github.com/divin/guai) — health tracker (dashboard + project website)
- [koku](https://github.com/divin/koku) — self-hosted time tracker
- [tana](https://github.com/divin/tana) — Jellyfin watch-history tracker
- [tenkatsu](https://github.com/divin/tenkatsu) — local-LLM proofreading tool
- [shuukatsu](https://github.com/divin/shuukatsu) — dead man's switch
- [sagashi](https://github.com/divin/sagashi) — federated search frontend

## 📁 What's in here

- `sass/kohaku/` — the library: `_tokens.scss` (three themes as CSS custom properties), `_reset.scss`, `_base.scss` (typography, page skeleton, accessibility helpers), `_components.scss` (buttons, form controls, cards, badges), plus the standardized component partials: `_chrome.scss` (site header/footer/page-header), `_app-shell.scss` (SPA topbar/bottom-nav), `_states.scss` (loading/empty/error), `_tabs.scss`, `_chips.scss`, `_pagination.scss`, `_activity-grid.scss`
- `sass/kohaku/kohaku.scss` — the main entrypoint (everything above); compiled by Zola to `/kohaku/kohaku.css`
- `sass/kohaku/fontawesome.scss` — opt-in icon layer (FontAwesome Free); compiled to `/kohaku/fontawesome.css`, fonts served from `/fonts/fontawesome/`
- `templates/` — canonical Zola templates: `base.html` (the page skeleton every app extends), `components/` (site-header, site-footer, theme-switch), `components.html` (Tera v2 components: card, state, chip, tab, pagination, activity legend)
- `static/` — `scripts/theme-switch.js` (no-build theme switching) and the FontAwesome font files
- `demo/` — the living style guide: every component in all three themes
- `DESIGN.md` — why it looks the way it does, and every token in one table

## 🎨 Themes

All themes are selected with a single attribute on the root element:

| Theme | Feel | Default accent |
|---|---|---|
| `paper` | warm light, like paper | `#b4552d` |
| `dusk` | warm mid-dark, between paper and coal | `#e86a38` |
| `coal` | deep warm dark | `#f05a28` |

```html
<html lang="en" data-theme="dusk">
```

Components never reference hex colors directly — only semantic tokens such as `--bg`, `--surface`, `--ink`, `--muted`, `--accent` — so any component works in any theme without changes.

## 🚀 Try the style guide

Prerequisite: [dart-sass](https://sass-lang.com/dart-sass/) (`sass`, or Node.js — the build falls back to `npx sass`) and [`just`](https://just.systems/).

```sh
just run    # builds demo/kohaku.css and serves the repo on http://localhost:8000/demo/
```

## 🔌 Using it in a project

Projects vendor this repository as a **git submodule at `themes/kohaku`** and set `theme = "kohaku"` in `zola.toml`. Requires **Zola ≥ 0.23**.

```sh
git submodule add https://github.com/divin/kohaku.git themes/kohaku
```

```toml
# zola.toml
theme = "kohaku"
compile_sass = true   # only needed if the project ships its own sass/

[extra]
kohaku_default_theme = "dusk"            # paper | dusk | coal
kohaku_nav = [{ name = "Status", path = "/status/" }]
kohaku_footer_text = "my app"
# kohaku_fontawesome = true              # opt-in icon layer
```

### How the CSS reaches the site (Zola 0.23 model)

Zola 0.23 always compiles a theme's Sass but does **not** put it on the
app's load path — apps cannot `@use` theme files. So kohaku ships
**pre-compiled stylesheets** instead:

- `/kohaku/kohaku.css` — tokens + reset + base + every standardized component
- `/kohaku/fontawesome.css` — opt-in icon layer

The theme's `base.html` links both (FA only when opted in). An app's own
`sass/` is for **app-specific rules only**, which reference the runtime
tokens (`var(--bg)`, …) — no Sass-side imports of kohaku needed. This
guarantees every app gets the identical compiled component CSS.

### Templates

Apps keep **no `base.html` of their own**; page templates extend the theme's:

```html
{% extends "base.html" %}
{% block content %} … {% endblock content %}
```

Chrome can be overridden block-by-block (`header`, `footer`, `head_extra`,
`title`, `description`, `favicon`) and disabled via
`kohaku_hide_header` / `kohaku_hide_footer` (SPA dashboards using the
`.topbar`/`.bottom-nav` app shell do this).

Reusable widgets are Tera v2 **components**, registered globally:

```html
{{<kohaku.state kind="empty" message="Nothing here yet." />}}
{% <kohaku.card title="Hello"> %}<p>Card content…</p>{% </kohaku.card> %}
```

See `templates/components.html` for the full list.

**Per-page subtitle in the header:** the site header renders an optional
`subtitle` next to the brand name. Tera v2 allows only
`extends`/`block`/`component` at a child template's top level, so set it
inside the `head_extra` block (which renders before the header include):

```html
{% block head_extra %}
  {% set subtitle = "time tracker" %}
  …
{% endblock head_extra %}
```

### Theme switcher

Shipped and wired by the theme: `static/scripts/theme-switch.js` plus the
pre-paint restore snippet, both already in `base.html`. The canonical
control is the `select.theme-switch[data-set-theme]` from
`templates/components/theme-switch.html`. The chosen theme persists under
the `kohaku-theme` localStorage key.

## 📦 Vendoring status

| Project | Submodule path | Default theme |
|---|---|---|
| divingavran | `themes/kohaku` | `coal` (fixed) |
| guai | `web/themes/kohaku`, `frontend/themes/kohaku` | `dusk` |
| koku | `frontend/themes/kohaku` | `dusk` |
| tana | `frontend/themes/kohaku` | `coal` (user-switchable) |
| tenkatsu | `site/themes/kohaku` | `paper` |
| shuukatsu | `frontend/themes/kohaku` | `dusk` |
| sagashi | `frontend/themes/kohaku` | `dusk` |

koku and tenkatsu have no git remote (local-only repos); their submodule URLs are absolute, so they still resolve.

### Adding it to another project

```sh
git submodule add https://github.com/divin/kohaku.git themes/kohaku
```

New projects should start from the updated
[`project-page-template`](https://github.com/divin/project-page-template),
which already carries the canonical skeleton.

## 🏷 Versioning

Kohaku follows [semver](https://semver.org/): **patch** for fixes, **minor**
for new components/tokens (backwards compatible), **major** for breaking
renames or removals. The `version` in `theme.toml` and the git tag move
together; app submodules pin commits (not tags), so bump deliberately and
update app pins when you want them to track a release.

```sh
# release flow
# 1. bump the version in theme.toml
# 2. sanity-check and tag (no v prefix)
just test
git commit -am "chore: release X.Y.Z"
git tag -a X.Y.Z && git push --follow-tags
```

## 🧪 Development

```sh
just          # format + build demo CSS
just check    # compile-check the library entrypoints
just test     # build + verify themes/tokens are present in output
just run      # serve the demo style guide on http://localhost:8000/demo/
```

## 📄 License

Licensed under the [GNU Affero General Public License v3.0](LICENSE), like the projects it is vendored into. The bundled FontAwesome Free fonts are CC BY 4.0 / SIL OFL 1.1 / MIT — see `static/fonts/fontawesome/LICENSE.md`.
