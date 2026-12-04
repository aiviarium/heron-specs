#!/usr/bin/env bash
# Builds https://aiviarium.helight.dev/ into <out dir>, using the heron checkout at $HERON_DIR (default ../heron).
#
#   scripts/pages.sh <out dir>
set -euo pipefail
[ $# -eq 1 ] || { echo "usage: scripts/pages.sh <out dir>" >&2; exit 2; }
mkdir -p "$1"
out=$(cd "$1" && pwd)
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

src=$(cd "${HERON_DIR:-../heron}" 2>/dev/null && pwd) ||
  { echo "pages: no heron checkout: set HERON_DIR, or check out aiviarium/heron at ../heron" >&2; exit 1; }
[ -f "$src/scripts/pages.sh" ] || { echo "pages: $src has no scripts/pages.sh" >&2; exit 1; }

rm -rf "${out:?}"/*

# The root site, site/index.heron, with every project it mounts.
bin="$src/.heron/bin/heron"
(cd "$src" && go build -o "$bin" ./cmd/heron)
work=$(mktemp -d)
(cd "$work" && "$bin" generate --entry "$root/site" docs >/dev/null)
cp -r "$work/.heron/docs/." "$out/"
rm -rf "$work"
test -f "$out/index.html"
echo "pages: /"

# Sparrow's and Rookery's sites stay as the root site mounted them.
test -f "$out/sparrow/index.html"
echo "pages: /sparrow/"
test -f "$out/rookery/index.html"
echo "pages: /rookery/"

# Heron's site is replaced by its build with every released version.
rm -rf "${out:?}/heron"
mkdir -p "$out/heron"
(cd "$src" && HERON_SPECS_DIR="$root/heron/spec" scripts/spec-setup.sh >/dev/null &&
  HERON_SPECS_DIR="$root/heron/spec" scripts/pages.sh "$out/heron")
test -f "$out/heron/index.html"
echo "pages: /heron/"
