#!/bin/sh
# Copy the game into play/index.html from a checkout of pmc-chz/sandseed, adding the site's
# favicon, canonical link and description so /play/ looks right in tabs, bookmarks and search.
# Usage: tools/update-game.sh ../sandseed
set -e
src="${1:-../sandseed}/index.html"
dir="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$dir/play"
head='<link rel="canonical" href="https://sandseed.app/play/">\
<meta name="description" content="Play Sandseed free in your browser: pour coloured sand, build barriers and recreate 94 pictures grain by grain.">\
<link rel="icon" href="/favicon.ico" sizes="48x48">\
<link rel="icon" type="image/png" sizes="32x32" href="/img/icon-32.png">\
<link rel="apple-touch-icon" href="/apple-touch-icon.png">'
sed "/<\/title>/a\\
$head" "$src" > "$dir/play/index.html"
grep -q 'https://sandseed.app/play/' "$dir/play/index.html"
echo "play/index.html updated from $src ($(cd "$(dirname "$src")" && git rev-parse --short HEAD 2>/dev/null || echo unknown))"
