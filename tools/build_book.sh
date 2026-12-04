#!/usr/bin/env bash
# 合成《实利论》：zh/ -> 标题归一 -> 单一 Markdown -> EPUB
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/dist"
mkdir -p "$OUT"

python3 -I "$ROOT/tools/normalize.py" "$ROOT/zh" "$ROOT/build/normalized"

cat "$ROOT"/build/normalized/实利论-*.md > "$OUT/实利论-全文.md"
echo "已合并 $(grep -c '^# ' "$OUT/实利论-全文.md") 卷"

if command -v pandoc >/dev/null 2>&1; then
  pandoc "$OUT/实利论-全文.md" \
    -o "$OUT/实利论.epub" \
    --toc --toc-depth=2 --split-level=1 \
    --metadata lang=zh-Hans \
    --metadata title="实利论" \
    --metadata author="考底利耶 造" \
    --epub-title-page=true \
    -f markdown+pipe_tables+footnotes+raw_html
  echo "EPUB -> $OUT/实利论.epub"
else
  echo "（未装 pandoc，跳过 EPUB。Markdown 已生成于 $OUT）"
fi
