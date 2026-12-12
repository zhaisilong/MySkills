#!/bin/sh
# Write a repository's AGENTS.md: generated personal and family layers, then its own project rules.
# Usage: agents.sh <target> [--family FILE]
set -eu

[ $# -ge 1 ] && [ -d "$1" ] || { echo 'Usage: agents.sh <target> [--family FILE]' >&2; exit 2; }
out="$(cd "$1" && pwd -P)/AGENTS.md"
family=""
[ "${2:-}" = "--family" ] && family=${3:?--family needs a file}
here=$(cd "$(dirname "$0")" && pwd -P)

# Copy a committed source between markers that name where it came from.
block() {
  dir=$(cd "$(dirname "$2")" && pwd -P)
  file=$(basename "$2")
  git -C "$dir" ls-files --error-unmatch -- "$file" >/dev/null 2>&1 && git -C "$dir" diff --quiet HEAD -- "$file" ||
    { echo "Refused: commit $2 first" >&2; exit 1; }
  repo=$(basename "$(git -C "$dir" rev-parse --show-toplevel)")
  echo "<!-- BEGIN $1 layer: generated from $repo@$(git -C "$dir" log -1 --format=%h -- "$file"). Edit the source, not here. -->"
  cat "$2"
  echo "<!-- END $1 layer -->"
}

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
{
  block personal "$here/../../../agents/personal.md"
  [ -z "$family" ] || { echo; block family "$family"; }
  if [ -f "$out" ]; then
    grep -q '^<!-- END personal layer -->$' "$out" || { echo "Refused: $out has no generated layers" >&2; exit 1; }
    [ -n "$family" ] || ! grep -q '^<!-- END family layer -->$' "$out" || { echo "Refused: $out has a family layer; pass --family" >&2; exit 1; }
    awk '/^<!-- END (personal|family) layer -->$/ { n = NR } { l[NR] = $0 } END { for (i = n + 1; i <= NR; i++) print l[i] }' "$out"
  else
    cat "$here/../templates/agents/project.md"
  fi
} > "$tmp"
cp "$tmp" "$out"
echo "Wrote $out. No commit."
