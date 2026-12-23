#!/bin/sh
# Compile the theme's Tailwind CSS with the classes used by a site's own
# templates and content added, into <site>/assets/css/compiled/main.css.
# Hugo picks a site's assets over the theme's, so the site then uses that
# file instead of the theme's compiled CSS.
#
# usage: scripts/build-site-css.sh <site-dir>
# Re-run after changing classes in the site's layouts or in the theme.
set -eu
theme=$(cd "$(dirname "$0")/.." && pwd)
site=$(cd "${1:?usage: $0 <site-dir>}" && pwd)
entry="$theme/assets/css/.site-entry.css"
trap 'rm -f "$entry"' EXIT

# @source paths are relative to the entry file, which sits next to main.css
cat > "$entry" <<CSS
@import "./main.css";
@source "$site/layouts";
@source "$site/content";
CSS

mkdir -p "$site/assets/css/compiled"
cd "$theme"
NODE_ENV=production npx @tailwindcss/cli -i "$entry" -o "$site/assets/css/compiled/main.css"
