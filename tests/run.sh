#!/bin/sh
# Check the scripts and the skill layout in a temporary directory. Usage: tests/run.sh
set -eu

root=$(cd "$(dirname "$0")/.." && pwd -P)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home" GIT_CONFIG_NOSYSTEM=1
unset AGENTS_PERSONAL
mkdir "$HOME"
git config --global user.name test
git config --global user.email test@example.com
fails=0

ok() { # ok NAME COMMAND...: the command must succeed
  name=$1; shift
  if "$@" >"$tmp/log" 2>&1; then echo "ok    $name"; else echo "FAIL  $name"; sed 's/^/      /' "$tmp/log"; fails=$((fails + 1)); fi
}
no() { # no NAME COMMAND...: the command must fail
  name=$1; shift
  if "$@" >"$tmp/log" 2>&1; then echo "FAIL  $name"; sed 's/^/      /' "$tmp/log"; fails=$((fails + 1)); else echo "ok    $name"; fi
}
has() { printf '%s\n' "$1" | grep -qF -- "$2"; }
commit() { git -C "$1" add -A && git -C "$1" commit -qm test; }

# A committed copy, so uncommitted edits can be tested and the checkout stays untouched.
repo="$tmp/MySkills"
mkdir "$repo"
cp -R "$root/README.md" "$root/INDEX.md" "$root/agents" "$root/scripts" "$root/skills" "$repo/"
git -C "$repo" init -q
commit "$repo"

# Skill layout. 1024 characters is the longest description every tool accepts.
short() { [ "$(sed -n 's/^description: //p' "$1" | wc -m)" -le 1024 ]; }
for d in "$repo"/skills/*/; do
  s=$(basename "$d")
  ok "layout: $s name matches its directory" grep -qx "name: $s" "$d/SKILL.md"
  ok "layout: $s has a short enough description" short "$d/SKILL.md"
  ok "layout: $s is in the index" grep -qF "(skills/$s/SKILL.md)" "$repo/INDEX.md"
done

# install.sh
dest="$tmp/my skills"
ok "install: --all" "$repo/scripts/install.sh" --dir "$dest" --all
ok "install: links resolve" test -f "$dest/repo-steward/SKILL.md"
mv "$repo/skills/mail-steward" "$tmp/removed"
ln -s "$tmp/nowhere" "$dest/foreign"
ok "install: --list shows a stale link" has "$("$repo/scripts/install.sh" --dir "$dest" --list)" "stale link"
ok "install: --uninstall --all" "$repo/scripts/install.sh" --dir "$dest" --uninstall --all
no "install: the stale link is gone" test -L "$dest/mail-steward"
ok "install: a foreign link is left alone" test -L "$dest/foreign"
mv "$tmp/removed" "$repo/skills/mail-steward"

# install.sh for Antigravity: copies in a project, symlinks at user level
p="$tmp/my project"
mkdir "$p"
ag() { "$repo/scripts/install.sh" --project "$p" --for antigravity "$@"; }
skill="$p/.agents/skills/repo-steward"
ok "antigravity: user level links into ~/.agents/skills" "$repo/scripts/install.sh" --for antigravity repo-steward
ok "antigravity: user level is a symlink" test -L "$HOME/.agents/skills/repo-steward"
ok "antigravity: a codex project link comes first" "$repo/scripts/install.sh" --project "$p" --for codex repo-steward
ok "antigravity: project install" ag repo-steward
no "antigravity: project skill is not a symlink" test -L "$skill"
ok "antigravity: scripts stay executable" test -x "$skill/scripts/agents.sh"
ok "antigravity: --list says up to date" has "$(ag --list)" "copy, up to date"
echo edit >> "$skill/SKILL.md"
ok "antigravity: --list says it differs" has "$(ag --list)" "copy, differs"
no "antigravity: a changed copy is not overwritten" ag repo-steward
no "antigravity: a changed copy is not removed" ag --uninstall repo-steward
ok "antigravity: the changed copy is still there" grep -qx edit "$skill/SKILL.md"
ok "antigravity: --update refreshes it" ag --update repo-steward
no "antigravity: still a copy after --update" test -L "$skill"
ok "antigravity: --update backs up the edit" grep -rqx edit "$p/.agents/skills-backup"
ok "antigravity: --uninstall removes an unchanged copy" ag --uninstall repo-steward
no "antigravity: the copy is gone" test -e "$skill"

# scaffold.sh and agents.sh
bin="$repo/skills/repo-steward/scripts"
main="$tmp/proj"
family="$main/agents/family.md"
ok "scaffold: main" "$bin/scaffold.sh" main "$main"
ok "scaffold: main has a manifesto" test -f "$main/MANIFESTO.md"
echo mine > "$main/README.md"
ok "scaffold: rerun" "$bin/scaffold.sh" main "$main"
ok "scaffold: existing files are kept" grep -qx mine "$main/README.md"
for f in $(cd "$main" && find . -name '*.md' ! -path './agents/*' | sed 's|^\./||'); do
  ok "map: $f is listed in the personal layer" grep -qF "\`$f\`" "$repo/agents/personal.md"
done
git -C "$main" init -q
no "agents: an uncommitted source is refused" "$bin/agents.sh" "$main" --family "$family"
commit "$main"
ok "agents: write" "$bin/agents.sh" "$main" --family "$family"
echo "- my rule" >> "$main/AGENTS.md"
cp "$main/AGENTS.md" "$tmp/good"
ok "agents: rerun" "$bin/agents.sh" "$main" --family "$family"
ok "agents: project rules are kept" cmp "$tmp/good" "$main/AGENTS.md"

refused() { # refused NAME: agents.sh must refuse AGENTS.md as it is and leave it alone
  cp "$main/AGENTS.md" "$tmp/before"
  no "agents: $1 is refused" "$bin/agents.sh" "$main" --family "$family"
  ok "agents: $1 leaves the file alone" cmp "$tmp/before" "$main/AGENTS.md"
}
{ echo top; cat "$tmp/good"; } > "$main/AGENTS.md"; refused "text above the blocks"
awk '{ print } /^<!-- END personal/ { print "between" }' "$tmp/good" > "$main/AGENTS.md"; refused "text between the blocks"
grep -v '^<!-- END family' "$tmp/good" > "$main/AGENTS.md"; refused "an unclosed block"
cp "$tmp/good" "$main/AGENTS.md"

echo >> "$repo/README.md"
commit "$repo"
git clone -q --depth 1 "file://$repo" "$tmp/other-name"
other="$tmp/other-name/skills/repo-steward/scripts/agents.sh"
ok "agents: --check ignores clone name and shallow history" "$other" "$main" --family "$family" --check
echo "- new rule" >> "$repo/agents/personal.md"
commit "$repo"
no "agents: --check reports changed text" "$bin/agents.sh" "$main" --family "$family" --check
ok "agents: an update is written" "$bin/agents.sh" "$main" --family "$family"
ok "agents: the new rule arrived" grep -qx -- "- new rule" "$main/AGENTS.md"
ok "agents: project rules survive the update" grep -qx -- "- my rule" "$main/AGENTS.md"

mkdir "$tmp/old"
echo "- old rule" > "$tmp/old/AGENTS.md"
no "agents: a hand-written file needs --adopt" "$bin/agents.sh" "$tmp/old"
ok "agents: --adopt" "$bin/agents.sh" "$tmp/old" --adopt
ok "agents: --adopt keeps the rules" grep -qx -- "- old rule" "$tmp/old/AGENTS.md"

# Secret pattern, taken from the skill itself. Samples are split so scanners skip this file.
# shellcheck disable=SC2016
grep -o "grep -HnIiE .*' <files>" "$repo/skills/change-steward/SKILL.md" | sed 's/ <files>$/ "$1"/' > "$tmp/scan.sh"
ok "secrets: the pattern is found in the skill" test -s "$tmp/scan.sh"
hit() { printf '%s\n' "$1" > "$tmp/sample"; sh "$tmp/scan.sh" "$tmp/sample"; }
x=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
for s in "SECRET""_KEY = 'x'" "PRIVATE""_KEY=x" "WANDB_API""_KEY=x" "\"pass""word\": \"x\"" "gh""p_$x" "s""k-$x" \
  "xo""xb-1234567890-abc" "AI""za$x" "postgres://user:""hunter2@host/db" "-----BEGIN PRIVATE"" KEY-----"; do
  ok "secrets: finds $(printf %.14s "$s")..." hit "$s"
done
for s in "tokenizer = load()" "max_tokens=5" "cache_key = record_id" "https://example.com:8080/a" "git@github.com:a/b.git"; do
  no "secrets: ignores $s" hit "$s"
done

[ "$fails" -eq 0 ] || { echo "$fails failed"; exit 1; }
echo "All passed"
