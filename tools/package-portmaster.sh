#!/bin/bash
# Usage: tools/package-portmaster.sh BUILD_DIR OUTPUT_DIR
set -euo pipefail
[ $# -eq 2 ] || { echo "usage: $0 BUILD_DIR OUTPUT_DIR" >&2; exit 2; }
root=$(cd "$(dirname "$0")/.." && pwd)
build=$(cd "$1" && pwd)
mkdir -p "$2"; out=$(cd "$2" && pwd)
[ -f "$build/ww" ] || { echo "missing $build/ww" >&2; exit 1; }
strip=$(command -v llvm-strip || ls /usr/lib/llvm-*/bin/llvm-strip | head -n1)
recomp=$(sed -n 's/^GC_RECOMP_DIR:PATH=//p' "$build/CMakeCache.txt")
starlet=$(sed -n 's/^GC_STARLET_DIR:PATH=//p' "$build/CMakeCache.txt")
port="$out/windwaker"
rm -rf "$port" "$out/windwaker.zip"
cp -R "$root/packaging/ports/windwaker" "$port"
mkdir -p "$port/windwaker/gamefiles" "$port/windwaker/licenses"
"$strip" -o "$port/windwaker/ww.aarch64" "$build/ww"
cp "$root/LICENSE" "$port/windwaker/licenses/LICENSE.windwaker.txt"
cp "$recomp/LICENSE" "$port/windwaker/licenses/LICENSE.gc-recomp.txt"
[ -f "$starlet/LICENSE" ] && cp "$starlet/LICENSE" "$port/windwaker/licenses/LICENSE.starlet.txt" || true
[ -f "$starlet/third_party/zstd/LICENSE" ] && cp "$starlet/third_party/zstd/LICENSE" "$port/windwaker/licenses/LICENSE.zstd.txt" || true
[ -f "$recomp/third_party/sbc-port-overlay/LICENSE" ] && cp "$recomp/third_party/sbc-port-overlay/LICENSE" "$port/windwaker/licenses/LICENSE.sbc-port-overlay.txt" || true
cp "$root/config/LICENSE.tww.txt" "$port/windwaker/licenses/"
cp "$root/config/GZLE01.symbols.txt" "$root/config/GZLE01.cfg" "$port/windwaker/"
echo "Place your disc image (.iso, .gcm or .rvz) in this folder." > "$port/windwaker/gamefiles/README.txt"
echo "windwaker experimental, gc-recomp $(git -C "$recomp" rev-parse --short HEAD 2>/dev/null || echo unknown)" > "$port/windwaker/VERSION"
stage=$(mktemp -d); trap 'rm -rf "$stage"' EXIT
cp "$port/Wind Waker.sh" "$stage/"
cp -R "$port/windwaker" "$stage/windwaker"
cp "$port/port.json" "$port/gameinfo.xml" "$stage/windwaker/"
cp "$port/README.md" "$stage/windwaker/windwaker.md"
(cd "$stage" && zip -qrX9 "$out/windwaker.zip" "Wind Waker.sh" windwaker)
echo "$out/windwaker.zip"
