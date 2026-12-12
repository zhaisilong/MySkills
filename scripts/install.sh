#!/bin/sh
# Install MySkills skills as symlinks.
# Usage: scripts/install.sh [--update] [--dir DIR] (--all | SKILL...)
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd -P)
skills_src="$repo_root/skills"
dir="$HOME/.agents/skills"
update=0
all=0
names=""

usage() {
  cat <<EOF
Usage: scripts/install.sh [--update] [--dir DIR] (--all | SKILL...)

  --all       install every skill under skills/
  --dir DIR   install directory, default ~/.agents/skills; for one project pass <project>/.agents/skills
  --update    for an existing copy: show the diff, back it up to <DIR>-backup/, then replace it with a symlink

Available skills:
$(ls "$skills_src" | sed 's/^/  /')
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --update) update=1 ;;
    --all) all=1 ;;
    --dir) [ $# -ge 2 ] || { usage; exit 2; }; dir=$2; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'Unknown option: %s\n' "$1" >&2; usage; exit 2 ;;
    *) names="$names $1" ;;
  esac
  shift
done

[ "$all" -eq 1 ] && names=$(ls "$skills_src")
[ -n "$names" ] || { usage; exit 2; }

mkdir -p "$dir"
dir=$(cd "$dir" && pwd -P)
backup_dir="$dir-backup"
status=0

for name in $names; do
  src="$skills_src/$name"
  dest="$dir/$name"

  if [ ! -f "$src/SKILL.md" ]; then
    printf 'Skipped %s: %s/SKILL.md not found\n' "$name" "$src" >&2
    status=1
    continue
  fi

  if [ -L "$dest" ]; then
    target=$(readlink "$dest")
    if [ "$target" = "$src" ]; then
      printf 'Up to date: %s -> %s\n' "$dest" "$src"
      continue
    fi
    if [ "$update" -eq 0 ]; then
      printf 'Skipped %s: symlink points to %s; use --update to point it at this repository\n' "$name" "$target" >&2
      status=1
      continue
    fi
    rm "$dest"
  elif [ -e "$dest" ]; then
    if [ "$update" -eq 0 ]; then
      printf 'Skipped %s: %s exists and is not a symlink; use --update to back it up and replace it\n' "$name" "$dest" >&2
      status=1
      continue
    fi
    printf '== %s: local copy vs repository (- local, + repository)\n' "$name"
    diff -ru "$dest" "$src" || true
    mkdir -p "$backup_dir"
    backup="$backup_dir/$name-$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    printf 'Backed up: %s\n' "$backup"
  fi

  ln -s "$src" "$dest"
  printf 'Installed: %s -> %s\n' "$dest" "$src"
done

exit "$status"
