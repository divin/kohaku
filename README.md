# Kohaku

**Kohaku (琥珀, *amber*) is a small design-system library** — Sass tokens and component patterns shared by the Zola-based frontends in this project family. It keeps their web UIs looking like one family: warm surfaces, ink text, and a single ember (terracotta) accent, in three switchable themes. The full design philosophy and token reference live in [DESIGN.md](DESIGN.md).

## 🏠 Projects using kohaku

- [divingavran.com](https://github.com/divin/divingavran) — personal website
- [guai](https://github.com/divin/guai) — health tracker (dashboard + project website)
- [koku](https://github.com/divin/koku) — self-hosted time tracker
- [tana](https://github.com/divin/tana) — Jellyfin watch-history tracker
- [tenkatsu](https://github.com/divin/tenkatsu) — local-LLM proofreading tool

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

Projects vendor this repository as a **git submodule** inside the Zola root's `sass` dir and load it in their Sass entrypoint. Because import paths are relative to the project's Sass root, the module sits at `<sass-root>/kohaku` and the library inside it at `kohaku/sass/`:

```scss
@use "kohaku/sass/kohaku"; // tokens (3 themes) + reset + base + components
```

Or, if a project keeps its own base styles and only wants the themes:

```scss
@use "kohaku/sass/tokens";
```

## 📦 Vendoring status (active)

Kohaku is published and vendored into all five frontends; all five are migrated to the tokens.

| Project | Submodule path | Default theme |
|---|---|---|
| divingavran | `sass/kohaku` | `coal` |
| guai | `web/sass/kohaku` | `dusk` |
| koku | `frontend/sass/kohaku` | `dusk` |
| tana | `frontend/sass/kohaku` | `coal` (user-switchable) |
| tenkatsu | `site/sass/kohaku` | `paper` |

koku and tenkatsu have no git remote (local-only repos); their submodule URLs are absolute, so they still resolve.

### Adding it to another project

```sh
# from the repo root; <sass-root> = the Zola root's sass directory
git submodule add https://github.com/divin/kohaku.git <sass-root>/kohaku
```

### Theme switcher

`scripts/theme-switch.js` ships as-is (no build step). Copy it into the
project's static dir and:

1. Add the **pre-paint restore** to `<head>` (before the stylesheet) so a
   reload never flashes the default theme:

   ```html
   <script>
     try {
       const stored = localStorage.getItem("kohaku-theme");
       if (stored) document.documentElement.dataset.theme = stored;
     } catch {}
   </script>
   ```

2. Add switcher controls — either buttons with `data-set-theme="<theme>"`
   or a `<select data-set-theme>` whose option values are theme names.
3. Include the script with `<script defer src="...theme-switch.js"></script>`;
   it restores the stored theme, wires the controls, and marks the active
   one (`aria-pressed` on buttons, value on selects).

The chosen theme persists under the `kohaku-theme` localStorage key.

## 🧪 Development

```sh
just          # format + build demo CSS
just check    # compile-check all Sass files
just test     # build + verify themes/tokens are present in output
just run      # serve demo/ on http://localhost:8000
```

## 📄 License

Licensed under the [GNU Affero General Public License v3.0](LICENSE), like the projects it is vendored into.
