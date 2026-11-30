# Kohaku

Shared design tokens & component patterns for the Zola-based frontends
(divingavran, guai, koku, tana, tenkatsu). Philosophy and token reference:
[DESIGN.md](DESIGN.md).

- `sass/` — the library: `_tokens.scss` (3 themes), `_reset.scss`,
  `_base.scss` (skeleton & a11y), `_components.scss` (buttons, fields, cards,
  badges, alerts), `kohaku.scss` (entrypoint)
- `demo/` — a static demo page showing every token and component in all three
  themes

## Vendoring plan (not yet active)

Status: **kohaku is not yet published.** The agreed mechanism is git
submodules, to be set up after the repo is pushed to GitHub.

Order of operations when publishing:

1. Create `github.com/divin/kohaku` and push this repo.
2. In each project, add the submodule **inside the Zola root's sass dir**
   (paths differ per project):

   | Project | Zola root | Submodule path |
   |---|---|---|
   | divingavran | `.` | `sass/kohaku` |
   | guai | `web` | `web/sass/kohaku` |
   | koku | `frontend` | `frontend/sass/kohaku` |
   | tana | `frontend` | `frontend/sass/kohaku` |
   | tenkatsu | `site` | `site/sass/kohaku` |

3. tenkatsu must `git init` (and ideally get a remote) before step 2;
   koku needs a remote too, but only for publishing itself — the submodule
   URL is absolute, so it works either way.
4. Until the submodule exists, nothing in the five projects has been
   migrated. No vendored copies are in place.

### Usage after vendoring

then in `sass/main.scss`:

```scss
@use "kohaku/kohaku"; // tokens (3 themes) + reset + base + components
```

Or, if a project keeps its own base styles and only wants the themes:

```scss
@use "kohaku/tokens";
```

and pick the default theme on the root element:

```html
<html lang="en" data-theme="dusk">
```

## Local development

```sh
just          # format + build demo CSS
just check    # compile-check all Sass files
just test     # build + verify themes/tokens are present in output
just run      # serve demo/ on http://localhost:8000
```

Requires [dart-sass](https://sass-lang.com/dart-sass/) (`sass`) and `just`.
