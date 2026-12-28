#!/bin/sh
# Scaffold a repository from templates without overwriting existing files.
# Usage: scaffold.sh <main|module|vendors> <target> [--name NAME]
set -eu

usage() {
  cat <<EOF
Usage: scaffold.sh <main|module|vendors> <target> [--name NAME]

  main     coordinating repository: README, MANIFESTO, ARCHITECTURE, NOMENCLATURE, DECISIONS, modules.tsv, modules/
  module   regular module: README, ARCHITECTURE
  vendors  vendors module: like module, with an upstream list and pip install -e . in the README
  --name   name written into the templates, default the target directory name; letters, digits, dot, underscore, hyphen only

All kinds also get CHANGELOG.md, docs/ (guide, plan, inbox), tmp/, trash/, works/, and .gitignore.
Existing files are always skipped, never overwritten.
EOF
}

[ $# -ge 2 ] || { usage; exit 2; }
kind=$1
target=$2
shift 2
name=""
while [ $# -gt 0 ]; do
  case "$1" in
    --name) [ $# -ge 2 ] || { usage; exit 2; }; name=$2; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown argument: %s\n' "$1" >&2; usage; exit 2 ;;
  esac
  shift
done

case "$kind" in
  main) layers="common main" ;;
  module) layers="common module" ;;
  vendors) layers="common module vendors" ;;
  *) printf 'Unknown kind: %s\n' "$kind" >&2; usage; exit 2 ;;
esac

[ -n "$name" ] || name=$(basename "$target")
case "$name" in
  *[!A-Za-z0-9._-]*|'') printf 'Invalid name: %s\n' "$name" >&2; exit 2 ;;
esac
mkdir -p "$target"
target=$(cd "$target" && pwd -P)
today=$(date +%Y-%m-%d)

templates=$(cd "$(dirname "$0")/../templates" && pwd -P)
staging=$(mktemp -d)
list=$(mktemp)
trap 'rm -rf "$staging" "$list"' EXIT

# Stack the layers: later layers override files of the same name
for layer in $layers; do
  cp -R "$templates/$layer/." "$staging/"
done
[ -f "$staging/gitignore" ] && mv "$staging/gitignore" "$staging/.gitignore"

created=0
skipped=0
(cd "$staging" && find . -type f | sort) > "$list"
while IFS= read -r rel; do
  rel=${rel#./}
  dest="$target/$rel"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    printf 'Skipped (exists): %s\n' "$rel"
    skipped=$((skipped + 1))
    [ "$rel" = ".gitignore" ] && printf '  Merge these entries into .gitignore by hand:\n%s\n' "$(sed 's/^/    /' "$staging/.gitignore")"
    continue
  fi
  mkdir -p "$(dirname "$dest")"
  sed -e "s/{{name}}/$name/g" -e "s/{{date}}/$today/g" "$staging/$rel" > "$dest"
  printf 'Created: %s\n' "$rel"
  created=$((created + 1))
done < "$list"

printf 'Done: %s (%s), %d created, %d skipped. No git init, no commit.\n' "$target" "$kind" "$created" "$skipped"
