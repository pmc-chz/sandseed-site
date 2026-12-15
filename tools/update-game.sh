#!/bin/sh
# Copy the game into play/index.html from a checkout of pmc-chz/sandseed, adding a canonical
# link and description for search. The game carries its own favicon and home-screen icon.
# Usage: tools/update-game.sh ../sandseed
set -e
src="${1:-../sandseed}/index.html"
dir="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$dir/play"
head='<link rel="canonical" href="https://sandseed.app/play/">\
<meta name="description" content="Play Sandseed free in your browser: pour coloured sand, build barriers and recreate 94 pictures grain by grain.">'
sed "/<\/title>/a\\
$head" "$src" > "$dir/play/index.html"
grep -q 'https://sandseed.app/play/' "$dir/play/index.html"
echo "play/index.html updated from $src ($(cd "$(dirname "$src")" && git rev-parse --short HEAD 2>/dev/null || echo unknown))"
