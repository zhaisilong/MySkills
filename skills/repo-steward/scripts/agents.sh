#!/bin/sh
# Write a repository's AGENTS.md: generated personal and family layers, then its own project rules.
# Usage: agents.sh <target> [--personal FILE] [--family FILE] [--adopt] [--check]
set -eu

usage() {
  cat <<EOF
Usage: agents.sh <target> [--personal FILE] [--family FILE] [--adopt] [--check]

  --personal FILE  personal layer source; default \$AGENTS_PERSONAL, then agents/personal.md
                   in the skills repository this script lives in; skipped when none exists
  --family FILE    family layer source, usually <main>/agents/family.md
  --adopt          keep an existing AGENTS.md without generated layers as the project rules
  --check          write nothing; exit 1 and show the diff when AGENTS.md is out of date

Sources must be committed. Only the generated blocks are rewritten; text after them is kept,
and text above or between them is refused, not dropped.
EOF
}

target=""
personal=""
family=""
adopt=0
check=0
while [ $# -gt 0 ]; do
  case "$1" in
    --personal) [ $# -ge 2 ] || { usage >&2; exit 2; }; personal=$2; shift ;;
    --family) [ $# -ge 2 ] || { usage >&2; exit 2; }; family=$2; shift ;;
    --adopt) adopt=1 ;;
    --check) check=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
    *) [ -z "$target" ] || { usage >&2; exit 2; }; target=$1 ;;
  esac
  shift
done
[ -n "$target" ] && [ -d "$target" ] || { usage >&2; exit 2; }
out="$(cd "$target" && pwd -P)/AGENTS.md"
here=$(cd "$(dirname "$0")" && pwd -P)

if [ -z "$personal" ]; then
  if [ -n "${AGENTS_PERSONAL:-}" ]; then
    personal=$AGENTS_PERSONAL
  elif [ -f "$here/../../../agents/personal.md" ]; then
    personal="$here/../../../agents/personal.md"
  fi
fi
for src in "$personal" "$family"; do
  [ -z "$src" ] || [ -f "$src" ] || { printf 'Refused: %s not found\n' "$src" >&2; exit 1; }
done

# Copy a committed source between markers that name where it came from.
block() {
  dir=$(cd "$(dirname "$2")" && pwd -P)
  file=$(basename "$2")
  if ! git -C "$dir" ls-files --error-unmatch -- "$file" >/dev/null 2>&1 ||
     ! git -C "$dir" diff --quiet HEAD -- "$file"; then
    printf 'Refused: commit %s first\n' "$2" >&2
    exit 1
  fi
  top=$(git -C "$dir" rev-parse --show-toplevel)
  rel=$(git -C "$dir" ls-files --full-name -- "$file")
  sha=$(git -C "$dir" log -1 --format=%h -- "$file")
  echo "<!-- BEGIN $1 layer: generated from $(basename "$top"):$rel@$sha. Edit the source, not here. -->"
  cat "$2"
  echo "<!-- END $1 layer -->"
}

has_layer() { [ -f "$out" ] && grep -q "^<!-- END $1 layer -->\$" "$out"; }

if has_layer personal && [ -z "$personal" ]; then
  echo "Refused: $out has a personal layer but no source was found; pass --personal" >&2; exit 1
fi
if has_layer family && [ -z "$family" ]; then
  echo "Refused: $out has a family layer; pass --family" >&2; exit 1
fi
if [ -f "$out" ] && ! has_layer personal && ! has_layer family && [ "$adopt" -eq 0 ]; then
  echo "Refused: $out has no generated layers; pass --adopt to keep it as the project rules" >&2; exit 1
fi
# Rewriting keeps only what follows the last block, so refuse text that would be lost.
if has_layer personal || has_layer family; then
  stray=$(awk '
    /^<!-- BEGIN (personal|family) layer: / { if (open) pend = pend "  line " open ": block is never closed\n"; open = NR; next }
    /^<!-- END (personal|family) layer -->$/ { open = 0; out = out pend; pend = ""; next }
    !open && NF { pend = pend "  line " NR ": " $0 "\n" }
    END { if (open) out = out "  line " open ": block is never closed\n"; printf "%s", out }
  ' "$out")
  if [ -n "$stray" ]; then
    printf 'Refused: %s has text outside the generated blocks that would be lost; move it below the last block:\n%s\n' "$out" "$stray" >&2
    exit 1
  fi
fi
[ -n "$personal" ] || echo "Note: no personal layer source found; skipping it" >&2

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
{
  sep=""
  [ -z "$personal" ] || { block personal "$personal"; sep=1; }
  [ -z "$family" ] || { [ -z "$sep" ] || echo; block family "$family"; }
  if has_layer personal || has_layer family; then
    awk '/^<!-- END (personal|family) layer -->$/ { n = NR } { l[NR] = $0 } END { for (i = n + 1; i <= NR; i++) print l[i] }' "$out"
  elif [ -f "$out" ]; then
    echo
    grep -q '^# Project rules$' "$out" || printf '# Project rules\n\n'
    cat "$out"
  else
    cat "$here/../templates/agents/project.md"
  fi
} > "$tmp"

# Compare the text only: the repository name and commit in the BEGIN lines differ between
# clones (another directory name, a shallow history) when the text is the same.
text() { sed 's/^\(<!-- BEGIN [a-z]* layer\): .*/\1/' "$1"; }
if [ -f "$out" ] && [ "$(text "$tmp")" = "$(text "$out")" ]; then
  echo "Up to date: $out"
  exit 0
fi
if [ "$check" -eq 1 ]; then
  echo "Out of date: $out (- current, + generated)"
  diff -u "$out" "$tmp" 2>/dev/null || [ -f "$out" ] || cat "$tmp"
  exit 1
fi
cp "$tmp" "$out"
echo "Wrote $out. No commit."
