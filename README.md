# Kohaku

Shared design tokens & component patterns for the Zola-based frontends
(divingavran, guai, koku, tana, tenkatsu). Philosophy and token reference:
[DESIGN.md](DESIGN.md).

- `sass/` — the library: `_tokens.scss` (3 themes), `_reset.scss`,
  `_base.scss` (skeleton & a11y), `_components.scss` (buttons, fields, cards,
  badges, alerts), `kohaku.scss` (entrypoint)
- `demo/` — a static demo page showing every token and component in all three
  themes

## Vendor into a project

```sh
# from the project root, e.g. ~/Documents/Projects/tana/frontend
git submodule add ../../kohaku.git sass/kohaku
```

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
