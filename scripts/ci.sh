#!/usr/bin/env bash
# Check, lint, format-check and render every package. Uses $HERON_BIN or builds ../heron.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

step() { printf '\n== %s\n' "$*"; }

heron="${HERON_BIN:-}"
if [ -z "$heron" ]; then
  src=""
  for d in ../heron ../specs-v0; do
    if [ -f "$d/cmd/heron/main.go" ]; then src="$(cd "$d" && pwd)"; break; fi
  done
  if [ -z "$src" ]; then
    echo "no heron binary: set HERON_BIN, or check out the implementation at ../heron" >&2
    exit 1
  fi
  step "build heron from $src"
  mkdir -p .heron/bin
  heron="$root/.heron/bin/heron"
  (cd "$src" && go build -o "$heron" ./cmd/heron)
fi
echo "heron: $heron"

# Plans are planning trees here, <project>/planning/, or issues; no
# repository of these projects keeps plan files, this one included.
step "no plan files"
plans=$(git ls-files | grep -iE '(^|/)(plans|roadmap)/|(^|/)(plan|roadmap)[^/]*\.md$|(^|/)status\.md$' | grep -v '\.heron\.md$' || true)
if [ -n "$plans" ]; then
  echo "plan files: write what they decide into a spec or a planning tree, and open work as an issue" >&2
  echo "$plans" >&2
  exit 1
fi

# Vale, for the prose lints: pinned, from the Go proxy. heron lint fails
# rather than skipping when it's missing.
export PATH="$PATH:$(go env GOPATH)/bin"
command -v vale >/dev/null || go install github.com/vale-cli/vale/v3/cmd/vale@v3.28.1
export HERON_REQUIRE_VALE=1

# A tree is a project's spec/ or docs/ folder with an index.heron: a spec
# package, or the docs of one.
trees=()
for f in */spec/index.heron */docs/index.heron; do
  [ -f "$f" ] && trees+=("${f%/index.heron}")
done
if [ ${#trees[@]} -eq 0 ]; then echo "no packages found" >&2; exit 1; fi

step "workspace"
"$heron" check .
"$heron" lint .

for p in "${trees[@]}"; do
  step "$p: check"
  "$heron" check "$p"
  step "$p: lint"
  "$heron" lint "$p"
  step "$p: fmt --check"
  "$heron" fmt --check "$p"
  step "$p: generate docs"
  (cd "$p" && "$heron" generate docs)
done

# Planning trees: open questions that import a spec, which never imports them.
for f in */planning/index.heron; do
  [ -f "$f" ] || continue
  p="${f%/index.heron}"
  step "$p: check"
  "$heron" check "$p"
  step "$p: lint"
  "$heron" lint "$p"
  step "$p: fmt --check"
  "$heron" fmt --check "$p"
done

# The house rules: a tree of their own that no package ships.
step "conventions: check"
"$heron" check conventions
step "conventions: lint"
"$heron" lint conventions
step "conventions: fmt --check"
"$heron" fmt --check conventions

# The root site, which mounts each project's.
step "site: check"
"$heron" check site
step "site: lint"
"$heron" lint site
step "site: fmt --check"
"$heron" fmt --check site
step "site: generate docs"
(cd site && "$heron" generate docs)

step "ok"
