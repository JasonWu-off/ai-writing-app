#!/usr/bin/env bash
# 下载并校验固定版本的 gitleaks；stdout 只输出可执行文件路径。
# 受保护路径（scripts/verify/**）：修改需经 docs/REVIEW.md 申请。
set -euo pipefail

VERSION="8.30.1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
TOOLS_DIR="${VERIFY_TOOLS_DIR:-$REPO_ROOT/.tools}"

os="$(uname -s)"
case "$os" in
  MINGW*|MSYS*|CYGWIN*) os="windows" ;;
  Linux) os="linux" ;;
  Darwin) os="darwin" ;;
  *) echo "bootstrap-gitleaks: 不支持的操作系统 $os" >&2; exit 2 ;;
esac
arch="$(uname -m)"
case "$arch" in
  x86_64|amd64) arch="x64" ;;
  aarch64|arm64) arch="arm64" ;;
  *) echo "bootstrap-gitleaks: 不支持的架构 $arch" >&2; exit 2 ;;
esac
platform="${os}_${arch}"

case "$platform" in
  windows_x64)     asset="gitleaks_${VERSION}_windows_x64.zip";       sha="d29144deff3a68aa93ced33dddf84b7fdc26070add4aa0f4513094c8332afc4e"; bin_name="gitleaks.exe" ;;
  linux_x64)       asset="gitleaks_${VERSION}_linux_x64.tar.gz";      sha="551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb"; bin_name="gitleaks" ;;
  linux_arm64)     asset="gitleaks_${VERSION}_linux_arm64.tar.gz";    sha="e4a487ee7ccd7d3a7f7ec08657610aa3606637dab924210b3aee62570fb4b080"; bin_name="gitleaks" ;;
  darwin_x64)      asset="gitleaks_${VERSION}_darwin_x64.tar.gz";     sha="dfe101a4db2255fc85120ac7f3d25e4342c3c20cf749f2c20a18081af1952709"; bin_name="gitleaks" ;;
  darwin_arm64)    asset="gitleaks_${VERSION}_darwin_arm64.tar.gz";   sha="b40ab0ae55c505963e365f271a8d3846efbc170aa17f2607f13df610a9aeb6a5"; bin_name="gitleaks" ;;
  *) echo "bootstrap-gitleaks: 无固定校验和的平台 $platform" >&2; exit 2 ;;
esac

final_dir="$TOOLS_DIR/gitleaks/$VERSION/$platform"
bin="$final_dir/$bin_name"
if [ -f "$bin" ]; then
  printf '%s\n' "$bin"
  exit 0
fi

for need in curl sha256sum; do
  if ! command -v "$need" >/dev/null 2>&1; then
    echo "bootstrap-gitleaks: 缺少 $need，无法下载或校验固定版本" >&2
    exit 2
  fi
done

cache_dir="$TOOLS_DIR/gitleaks/$VERSION/cache"
mkdir -p "$cache_dir" "$final_dir"
archive="$cache_dir/$asset"
url="https://github.com/gitleaks/gitleaks/releases/download/v${VERSION}/${asset}"

if [ ! -f "$archive" ]; then
  echo "bootstrap-gitleaks: 下载 gitleaks v${VERSION} (${platform})..." >&2
  curl -fsSL --retry 3 --connect-timeout 20 --max-time 300 -o "$archive.part" "$url" >&2
  mv "$archive.part" "$archive"
fi

actual="$(sha256sum "$archive" | awk '{print $1}')"
if [ "$actual" != "$sha" ]; then
  echo "bootstrap-gitleaks: 校验和不匹配，拒绝使用。期望 $sha，实际 $actual" >&2
  rm -f "$archive"
  exit 3
fi

tmp_dir="$TOOLS_DIR/gitleaks/$VERSION/tmp-${platform}-$$"
rm -rf "$tmp_dir"
mkdir -p "$tmp_dir"
case "$asset" in
  *.zip)
    if command -v unzip >/dev/null 2>&1; then
      unzip -oq "$archive" -d "$tmp_dir" >&2
    else
      tar -xf "$archive" -C "$tmp_dir" >&2
    fi
    ;;
  *.tar.gz)
    tar -xzf "$archive" -C "$tmp_dir" >&2
    ;;
esac
if [ ! -f "$tmp_dir/$bin_name" ]; then
  echo "bootstrap-gitleaks: 解压后未找到 $bin_name" >&2
  rm -rf "$tmp_dir"
  exit 3
fi
cp "$tmp_dir/$bin_name" "$bin.part"
chmod +x "$bin.part"
mv "$bin.part" "$bin"
rm -rf "$tmp_dir"
printf '%s\n' "$bin"
