#!/usr/bin/env bash
# Build the demo stylesheet from the library sources.
# Output: demo/kohaku.css
set -euo pipefail

demo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../demo" && pwd)"
sass_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../sass/kohaku" && pwd)"

# Use the sass binary if present, otherwise fall back to npx.
if command -v sass >/dev/null 2>&1; then
    sass_bin=(sass)
else
    sass_bin=(npx --yes sass)
fi

# Compile the library entrypoint; --no-source-map keeps the demo folder clean.
"${sass_bin[@]}" --no-source-map "$sass_dir/kohaku.scss:$demo_dir/kohaku.css"

echo "Built $demo_dir/kohaku.css"
