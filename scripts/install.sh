#!/bin/sh
# Install MySkills skills as symlinks for Codex and Claude Code.
# Usage: scripts/install.sh [--for codex|claude|both] [--project DIR | --dir DIR] [--update | --uninstall] (--all | SKILL...)
#        scripts/install.sh --list [--for ...] [--project DIR | --dir DIR]
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd -P)
skills_src="$repo_root/skills"
tool=both
project=""
custom_dir=""
action=install
all=0
names=""

usage() {
  cat <<EOF
Usage: scripts/install.sh [--for codex|claude|both] [--project DIR | --dir DIR] [--update | --uninstall] (--all | SKILL...)
       scripts/install.sh --list [--for codex|claude|both] [--project DIR | --dir DIR]

  --for TOOL     codex: ~/.agents/skills; claude: ~/.claude/skills; both (default)
  --project DIR  install for one project: DIR/.agents/skills and/or DIR/.claude/skills
  --dir DIR      install into exactly DIR, ignoring --for
  --all          every skill under skills/
  --update       for an existing copy: show the diff, back it up to <install dir>-backup/, then replace it with a symlink
  --uninstall    remove symlinks that point into this repository, with --all also those of
                 skills it no longer has; copies and other links are left alone
  --list         show each skill and whether it is installed in the chosen directories

Available skills:
$(for d in "$skills_src"/*/; do printf '  %s\n' "$(basename "$d")"; done)
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --for) [ $# -ge 2 ] || { usage >&2; exit 2; }; tool=$2; shift ;;
    --project) [ $# -ge 2 ] || { usage >&2; exit 2; }; project=$2; shift ;;
    --dir) [ $# -ge 2 ] || { usage >&2; exit 2; }; custom_dir=$2; shift ;;
    --update) action=update ;;
    --uninstall) action=uninstall ;;
    --list) action=list ;;
    --all) all=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
    *) names="$names
$1" ;;
  esac
  shift
done

case "$tool" in
  codex) subdirs=".agents/skills" ;;
  claude) subdirs=".claude/skills" ;;
  both) subdirs=".agents/skills .claude/skills" ;;
  *) printf 'Unknown tool: %s\n' "$tool" >&2; usage >&2; exit 2 ;;
esac
[ -z "$project" ] || [ -z "$custom_dir" ] || { echo '--project and --dir cannot be combined' >&2; exit 2; }
if [ -n "$custom_dir" ]; then
  dirs=$custom_dir
else
  base=$HOME
  [ -z "$project" ] || base=$(cd "$project" && pwd -P)
  dirs=""
  for s in $subdirs; do dirs="$dirs
$base/$s"; done
fi

if [ "$all" -eq 1 ] || [ "$action" = list ]; then
  names=$(for d in "$skills_src"/*/; do basename "$d"; done)
fi
[ -n "$names" ] || { usage >&2; exit 2; }

# Names of links in $1 that point at skills this repository no longer has.
stale() {
  for link in "$1"/*; do
    [ -L "$link" ] && [ ! -e "$link" ] || continue
    [ "$(readlink "$link")" = "$skills_src/$(basename "$link")" ] || continue
    basename "$link"
  done
}

status=0
# Paths may contain spaces: split lists on newlines only.
IFS='
'

for dir in $dirs; do
  if [ "$action" = list ]; then
    printf '%s\n' "$dir"
    for name in $names; do
      dest="$dir/$name"
      if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$skills_src/$name" ]; then state="installed"
      elif [ -L "$dest" ]; then state="other link -> $(readlink "$dest")"
      elif [ -e "$dest" ]; then state="local copy"
      else state="-"; fi
      printf '  %-20s %s\n' "$name" "$state"
    done
    for name in $(stale "$dir"); do
      printf '  %-20s %s\n' "$name" "stale link: no longer in this repository"
    done
    continue
  fi

  [ "$action" = uninstall ] || mkdir -p "$dir"
  [ -d "$dir" ] || { printf 'Nothing to uninstall in %s\n' "$dir"; continue; }
  dir=$(cd "$dir" && pwd -P)
  backup_dir="$dir-backup"

  targets=$names
  if [ "$action" = uninstall ] && [ "$all" -eq 1 ]; then
    targets="$names
$(stale "$dir")"
  fi
  for name in $targets; do
    src="$skills_src/$name"
    dest="$dir/$name"

    if [ "$action" = uninstall ]; then
      if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        rm "$dest"
        printf 'Removed: %s\n' "$dest"
      elif [ -e "$dest" ] || [ -L "$dest" ]; then
        printf 'Left alone %s: not a symlink into this repository\n' "$dest" >&2
        status=1
      fi
      continue
    fi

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
      if [ "$action" != update ]; then
        printf 'Skipped %s: symlink points to %s; use --update to point it at this repository\n' "$dest" "$target" >&2
        status=1
        continue
      fi
      rm "$dest"
    elif [ -e "$dest" ]; then
      if [ "$action" != update ]; then
        printf 'Skipped %s: exists and is not a symlink; use --update to back it up and replace it\n' "$dest" >&2
        status=1
        continue
      fi
      printf '== %s: local copy vs repository (- local, + repository)\n' "$dest"
      diff -ru "$dest" "$src" || true
      mkdir -p "$backup_dir"
      backup="$backup_dir/$name-$(date +%Y%m%d%H%M%S)"
      mv "$dest" "$backup"
      printf 'Backed up: %s\n' "$backup"
    fi

    ln -s "$src" "$dest"
    printf 'Installed: %s -> %s\n' "$dest" "$src"
  done
done

exit "$status"
