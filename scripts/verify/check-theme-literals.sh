#!/usr/bin/env bash
# 禁止 theme 目录外硬编码色值与圆角字面量（S-4 起生效；由 tokens 阶段调用）。
# 受保护路径（scripts/verify/**）：修改需经 docs/REVIEW.md 申请。
set -uo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT" || exit 2

# 只扫描产品源码目录；theme 是唯一允许出现数值字面量的地方。
scan_dirs=()
for d in app core feature; do
  [ -d "$d" ] && scan_dirs+=("$d")
done
if [ "${#scan_dirs[@]}" -eq 0 ]; then
  echo "theme-literals: 尚无产品源码目录，零命中"
  exit 0
fi

hits=0
while IFS= read -r -d '' f; do
  # 跳过生成/构建与测试目录
  case "$f" in
    */build/*|*/theme/*|*/src/test/*|*/src/androidTest/*|*/src/testFixtures/*) continue ;;
  esac
  if grep -nHE 'Color\(0x[0-9A-Fa-f]{6,8}\)|#[0-9A-Fa-f]{6}([0-9A-Fa-f]{2})?\b|0x[0-9A-Fa-f]{8}' "$f" >/dev/null 2>&1; then
    echo "theme-literals: 硬编码色值: $f"
    grep -nHE 'Color\(0x[0-9A-Fa-f]{6,8}\)|#[0-9A-Fa-f]{6}([0-9A-Fa-f]{2})?\b|0x[0-9A-Fa-f]{8}' "$f" || true
    hits=1
  fi
  if grep -nHE 'RoundedCornerShape\([^)]*[0-9]' "$f" >/dev/null 2>&1; then
    echo "theme-literals: 硬编码圆角字面量: $f"
    grep -nHE 'RoundedCornerShape\([^)]*[0-9]' "$f" || true
    hits=1
  fi
done < <(find "${scan_dirs[@]}" -type f -name '*.kt' -print0)

if [ "$hits" -ne 0 ]; then
  echo "theme-literals: FAIL — 请改用 tokens 生成的主题值"
  exit 1
fi
echo "theme-literals: PASS — theme 目录外零命中"
exit 0
