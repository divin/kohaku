# Kohaku — shared design tokens, components, and the Zola theme.

# Format the shell scripts, then build the demo CSS.
default: fmt build

# Compile-check the library entrypoints against the real compiler.
check:
    #!/bin/sh
    if command -v sass >/dev/null 2>&1; then sass_bin="sass"; else sass_bin="npx --yes sass"; fi
    for f in sass/kohaku/kohaku.scss sass/kohaku/fontawesome.scss; do
        $sass_bin --no-source-map "$f:/tmp/kohaku-check.css" >/dev/null || exit 1
    done
    echo "Sass compiles cleanly"

# Build the demo stylesheet.
build:
    bash scripts/build-demo.sh

# Sanity-test the built CSS: required themes and tokens must be present.
# (dart-sass strips attribute-selector quotes, so grep for the bare form.)
test: build
    grep -q 'data-theme=dusk' demo/kohaku.css
    grep -q 'data-theme=coal' demo/kohaku.css
    grep -q -- '--accent:' demo/kohaku.css
    grep -q -- '--color-scheme: dark' demo/kohaku.css
    echo "Token sanity checks passed"

# Serve the demo locally (from the repo root so /static/scripts/theme-switch.js resolves).
run: build
    python3 -m http.server 8000

# Format shell scripts.
fmt:
    shfmt -w scripts/*.sh 2>/dev/null || true
