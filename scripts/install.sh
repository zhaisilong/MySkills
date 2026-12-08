#!/bin/sh
# 以软链接安装 MySkills 中的技能。
# 用法：scripts/install.sh [--update] [--dir 目录] (--all | 技能名...)
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd -P)
skills_src="$repo_root/skills"
dir="$HOME/.agents/skills"
update=0
all=0
names=""

usage() {
  cat <<EOF
用法：scripts/install.sh [--update] [--dir 目录] (--all | 技能名...)

  --all       安装 skills/ 下的全部技能
  --dir 目录  安装目录，默认 ~/.agents/skills；项目内使用时传 <项目>/.agents/skills
  --update    已存在的复制副本：显示差异、备份到 <目录>-backup/，再改为软链接

可选技能：
$(ls "$skills_src" | sed 's/^/  /')
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --update) update=1 ;;
    --all) all=1 ;;
    --dir) [ $# -ge 2 ] || { usage; exit 2; }; dir=$2; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) printf '未知选项：%s\n' "$1" >&2; usage; exit 2 ;;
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
    printf '跳过 %s：未找到 %s/SKILL.md\n' "$name" "$src" >&2
    status=1
    continue
  fi

  if [ -L "$dest" ]; then
    target=$(readlink "$dest")
    if [ "$target" = "$src" ]; then
      printf '已是最新：%s -> %s\n' "$dest" "$src"
      continue
    fi
    if [ "$update" -eq 0 ]; then
      printf '跳过 %s：软链接指向 %s，使用 --update 改指向本仓库\n' "$name" "$target" >&2
      status=1
      continue
    fi
    rm "$dest"
  elif [ -e "$dest" ]; then
    if [ "$update" -eq 0 ]; then
      printf '跳过 %s：%s 已存在且不是软链接，使用 --update 备份后替换\n' "$name" "$dest" >&2
      status=1
      continue
    fi
    printf '== %s 本地副本与仓库的差异（- 本地，+ 仓库）\n' "$name"
    diff -ru "$dest" "$src" || true
    mkdir -p "$backup_dir"
    backup="$backup_dir/$name-$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    printf '已备份：%s\n' "$backup"
  fi

  ln -s "$src" "$dest"
  printf '已安装：%s -> %s\n' "$dest" "$src"
done

exit "$status"
