#!/usr/bin/env bash
# The combined site, published at https://aiviarium.helight.dev/: one folder
# per project that has a docs tree, as /heron/, and a landing page at the root
# that links them. .github/workflows/pages.yml runs it on GitHub.
#
#   scripts/pages.sh <out dir>
#
# Heron's site is built by the implementation's own scripts/pages.sh, from a
# checkout of aiviarium/heron at $HERON_DIR (default ../heron), with this
# checkout as the spec: its versions under v/ come from heron's releases, as
# they always have. Every other project's docs tree is built by that heron,
# as the tree is now.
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

projects=()
for f in */docs/index.heron; do
  [ -f "$f" ] && projects+=("${f%%/*}")
done
[ ${#projects[@]} -gt 0 ] || { echo "pages: no project has a docs/index.heron" >&2; exit 1; }

for p in "${projects[@]}"; do
  mkdir -p "$out/$p"
  if [ "$p" = heron ]; then
    (cd "$src" && HERON_SPECS_DIR="$root/heron/spec" scripts/spec-setup.sh >/dev/null &&
      HERON_SPECS_DIR="$root/heron/spec" scripts/pages.sh "$out/$p")
  else
    work=$(mktemp -d)
    (cd "$work" && "$src/.heron/bin/heron" generate --entry "$root/$p/docs" docs >/dev/null)
    cp -r "$work/.heron/docs/." "$out/$p/"
    rm -rf "$work"
  fi
  test -f "$out/$p/index.html"
  echo "pages: /$p/"
done

# The landing page: a link to each project's site, titled with its site's
# own title.
title() { grep -o '<title>[^<]*</title>' "$out/$1/index.html" | head -1 | sed 's:</*title>::g'; }
{
  cat <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>aiviarium specs</title>
<style>
  :root { color-scheme: light dark; font-family: system-ui, sans-serif; }
  body { max-width: 40rem; margin: 4rem auto; padding: 0 1.5rem; line-height: 1.5; }
  h1 { font-size: 1.5rem; margin-bottom: .25rem; }
  p { margin-top: 0; opacity: .75; }
  ul { list-style: none; padding: 0; }
  li { margin: .75rem 0; }
  a { font-size: 1.125rem; }
  small { display: block; opacity: .7; }
</style>
</head>
<body>
<h1>aiviarium specs</h1>
<p>The specs of each project, with the docs built from them. Their source is <a href="https://github.com/aiviarium/specs">aiviarium/specs</a>.</p>
<ul>
EOF
  for p in "${projects[@]}"; do
    printf '<li><a href="%s/">%s</a><small>/%s/</small></li>\n' "$p" "$(title "$p")" "$p"
  done
  printf '</ul>\n</body>\n</html>\n'
} >"$out/index.html"
echo "pages: / lists ${projects[*]}"
