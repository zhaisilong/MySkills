#!/bin/sh
# 按模板初始化仓库骨架，不覆盖已有文件。
# 用法：scaffold.sh <main|module|vendors> <目标目录> [--name 名称]
set -eu

usage() {
  cat <<EOF
用法：scaffold.sh <main|module|vendors> <目标目录> [--name 名称]

  main     协调仓库：README、ARCHITECTURE、NOMENCLATURE、DECISIONS、modules.tsv、modules/
  module   普通模块：README、ARCHITECTURE
  vendors  vendors 模块：同 module，README 加上游列表和 pip install -e . 安装说明
  --name   写进模板的名称，默认取目标目录名；只能含字母、数字、点、下划线和连字符

三种都会生成 CHANGELOG.md、docs/（guide、plan、inbox）、tmp/、trash/、works/ 和 .gitignore。
已存在的文件一律跳过，不会覆盖。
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
    *) printf '未知参数：%s\n' "$1" >&2; usage; exit 2 ;;
  esac
  shift
done

case "$kind" in
  main) layers="common main" ;;
  module) layers="common module" ;;
  vendors) layers="common module vendors" ;;
  *) printf '未知类型：%s\n' "$kind" >&2; usage; exit 2 ;;
esac

[ -n "$name" ] || name=$(basename "$target")
case "$name" in
  *[!A-Za-z0-9._-]*|'') printf '名称不合法：%s\n' "$name" >&2; exit 2 ;;
esac
mkdir -p "$target"
target=$(cd "$target" && pwd -P)
today=$(date +%Y-%m-%d)

templates=$(cd "$(dirname "$0")/../templates" && pwd -P)
staging=$(mktemp -d)
list=$(mktemp)
trap 'rm -rf "$staging" "$list"' EXIT

# 按层叠加：后面的层覆盖前面的同名文件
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
    printf '跳过（已存在）：%s\n' "$rel"
    skipped=$((skipped + 1))
    [ "$rel" = ".gitignore" ] && printf '  请手动把以下条目合并进 .gitignore：\n%s\n' "$(sed 's/^/    /' "$staging/.gitignore")"
    continue
  fi
  mkdir -p "$(dirname "$dest")"
  sed -e "s/{{name}}/$name/g" -e "s/{{date}}/$today/g" "$staging/$rel" > "$dest"
  printf '新建：%s\n' "$rel"
  created=$((created + 1))
done < "$list"

printf '完成：%s（%s），新建 %d 个，跳过 %d 个。未执行 git init，也未提交。\n' "$target" "$kind" "$created" "$skipped"
