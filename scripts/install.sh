#!/bin/sh
# Install MySkills skills for Codex, Claude Code, and Antigravity: symlinks, or copies where a tool ignores symlinks.
# Usage: scripts/install.sh [--for codex|claude|antigravity|both] [--project DIR | --dir DIR] [--update | --uninstall] (--all | SKILL...)
#        scripts/install.sh --list [--for ...] [--project DIR | --dir DIR]
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd -P)
skills_src="$repo_root/skills"
tool=both
project=""
custom_dir=""
action=install
all=0
copy=0
names=""

usage() {
  cat <<EOF
Usage: scripts/install.sh [--for codex|claude|antigravity|both] [--project DIR | --dir DIR] [--update | --uninstall] (--all | SKILL...)
       scripts/install.sh --list [--for codex|claude|antigravity|both] [--project DIR | --dir DIR]

  --for TOOL     codex: ~/.agents/skills; claude: ~/.claude/skills; both (default): those two;
                 antigravity: ~/.agents/skills, the same directory as codex
  --project DIR  install for one project: DIR/.agents/skills and/or DIR/.claude/skills;
                 with --for antigravity as copies, because it ignores project symlinks
                 that lead outside the project
  --dir DIR      install into exactly DIR, ignoring --for
  --all          every skill under skills/
  --update       for an existing copy: show the diff, back it up to <install dir>-backup/, then replace it
  --uninstall    remove symlinks that point into this repository, with --all also those of
                 skills it no longer has; other links are left alone, and so are copies,
                 except unchanged ones with --project --for antigravity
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
  antigravity) subdirs=".agents/skills" ;;
  both) subdirs=".agents/skills .claude/skills" ;;
  *) printf 'Unknown tool: %s\n' "$tool" >&2; usage >&2; exit 2 ;;
esac
[ -z "$project" ] || [ -z "$custom_dir" ] || { echo '--project and --dir cannot be combined' >&2; exit 2; }
if [ -n "$custom_dir" ]; then
  dirs=$custom_dir
else
  # Antigravity skips project skills that are symlinks to somewhere outside the project.
  if [ -n "$project" ] && [ "$tool" = antigravity ]; then copy=1; fi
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

same() { [ ! -L "$1" ] && diff -r "$1" "$2" >/dev/null 2>&1; }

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
      elif same "$dest" "$skills_src/$name"; then state="copy, up to date"
      elif [ -e "$dest" ]; then state="copy, differs from the repository"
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
      elif [ "$copy" -eq 1 ] && [ -d "$dest" ] && same "$dest" "$src"; then
        rm -r "$dest"
        printf 'Removed: %s\n' "$dest"
      elif [ -e "$dest" ] || [ -L "$dest" ]; then
        printf 'Left alone %s: not a symlink into this repository, or a changed copy\n' "$dest" >&2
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
      if [ "$target" = "$src" ] && [ "$copy" -eq 0 ]; then
        printf 'Up to date: %s -> %s\n' "$dest" "$src"
        continue
      fi
      if [ "$target" != "$src" ] && [ "$action" != update ]; then
        printf 'Skipped %s: symlink points to %s; use --update to point it at this repository\n' "$dest" "$target" >&2
        status=1
        continue
      fi
      rm "$dest"
    elif [ "$copy" -eq 1 ] && same "$dest" "$src"; then
      printf 'Up to date: %s\n' "$dest"
      continue
    elif [ -e "$dest" ]; then
      if [ "$action" != update ]; then
        printf 'Skipped %s: a copy that differs or is not a symlink; use --update to back it up and replace it\n' "$dest" >&2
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

    if [ "$copy" -eq 1 ]; then
      cp -R "$src" "$dest"
      printf 'Copied: %s\n' "$dest"
    else
      ln -s "$src" "$dest"
      printf 'Installed: %s -> %s\n' "$dest" "$src"
    fi
  done
done

if [ -n "$project" ] && [ "$copy" -eq 0 ] && [ "$tool" != claude ] && [ "$action" = install ]; then
  echo 'Note: Antigravity ignores these project symlinks; for it, run again with --for antigravity.'
fi
exit "$status"
