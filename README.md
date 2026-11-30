# Kohaku

**Kohaku (琥珀, *amber*) is a small design-system library** — Sass tokens and component patterns shared by the Zola-based frontends in this project family (divingavran.com, guai, koku, tana, tenkatsu). It keeps their web UIs looking like one family: warm surfaces, ink text, and a single ember (terracotta) accent, in three switchable themes. The full design philosophy and token reference live in [DESIGN.md](DESIGN.md).

- `sass/` — the library: `_tokens.scss` (three themes as CSS custom properties), `_reset.scss` (minimal reset), `_base.scss` (typography, page skeleton, accessibility helpers), `_components.scss` (buttons, form fields, cards, badges, alerts), and `kohaku.scss` (the entrypoint projects `@use`)
- `demo/` — a static demo page showing every token and component in all three themes, with a live theme switcher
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

## 🚀 Try the demo

Prerequisite: [dart-sass](https://sass-lang.com/dart-sass/) (`sass`, or Node.js — the build falls back to `npx sass`) and [`just`](https://just.systems/).

```sh
just run    # builds demo/kohaku.css and serves demo/ on http://localhost:8000
```

## 🔌 Using it in a project

Projects vendor this repository and load it in their Sass entrypoint:

```scss
@use "kohaku/kohaku"; // tokens (3 themes) + reset + base + components
```

Or, if a project keeps its own base styles and only wants the themes:

```scss
@use "kohaku/tokens";
```

## 📦 Vendoring plan (not yet active)

Status: **kohaku is not yet published.** The agreed mechanism is git submodules, to be set up after the repo is pushed to GitHub.

Order of operations when publishing:

1. Create `github.com/divin/kohaku` and push this repo.
2. In each project, add the submodule **inside the Zola root's sass dir** (paths differ per project):

   | Project | Zola root | Submodule path |
   |---|---|---|
   | divingavran | `.` | `sass/kohaku` |
   | guai | `web` | `web/sass/kohaku` |
   | koku | `frontend` | `frontend/sass/kohaku` |
   | tana | `frontend` | `frontend/sass/kohaku` |
   | tenkatsu | `site` | `site/sass/kohaku` |

3. tenkatsu must `git init` (and ideally get a remote) before step 2; koku needs a remote too, but only for publishing itself — the submodule URL is absolute, so it works either way.
4. Until the submodule exists, nothing in the five projects has been migrated. No vendored copies are in place.

## 🧪 Development

```sh
just          # format + build demo CSS
just check    # compile-check all Sass files
just test     # build + verify themes/tokens are present in output
just run      # serve demo/ on http://localhost:8000
```

## 📄 License

Licensed under the [GNU Affero General Public License v3.0](LICENSE), like the projects it is vendored into.
