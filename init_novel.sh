#!/usr/bin/env bash
# init_novel.sh — Mulai novel baru dari NCF
# Pakai: ./init_novel.sh <nama_novel> [direktori_target]
# Contoh: ./init_novel.sh Ravenrock ~/Novels

set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Pakai: $0 <nama_novel> [direktori_target]"
    echo "Contoh: $0 Ravenrock ~/Novels"
    exit 1
fi

NOVEL_NAME="$1"
TARGET_DIR="${2:-$PWD}"

# Direktori framework = tempat skrip ini berada
FRAMEWORK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Cek struktur framework
if [ ! -d "$FRAMEWORK_DIR/SYSTEM" ] || [ ! -d "$FRAMEWORK_DIR/TEMPLATE" ]; then
    echo "Error: SYSTEM/ atau TEMPLATE/ tidak ditemukan di $FRAMEWORK_DIR"
    echo "Skrip ini harus dijalankan dari root repo NCF."
    exit 1
fi

NOVEL_PATH="$TARGET_DIR/$NOVEL_NAME"

# Cek target belum ada
if [ -e "$NOVEL_PATH" ]; then
    echo "Error: $NOVEL_PATH sudah ada. Batal."
    exit 1
fi

echo "Membuat novel '$NOVEL_NAME' di $TARGET_DIR ..."

# 1. Copy TEMPLATE
cp -r "$FRAMEWORK_DIR/TEMPLATE" "$NOVEL_PATH"

# 2. Copy SYSTEM ke 00_SYSTEM/
cp -r "$FRAMEWORK_DIR/SYSTEM/"* "$NOVEL_PATH/00_SYSTEM/"

# 3. Init git
cd "$NOVEL_PATH"
git init --quiet
git add -A

# Ambil versi framework
VERSION="unknown"
if [ -f "$NOVEL_PATH/00_SYSTEM/VERSION.md" ]; then
    VERSION=$(grep -Eo 'NCF\s*:\s*v[0-9]+\.[0-9]+\.[0-9]+' "$NOVEL_PATH/00_SYSTEM/VERSION.md" | head -1 | sed 's/.*v/v/')
fi

git commit --quiet -m "init novel '$NOVEL_NAME' dari NCF $VERSION"

echo ""
echo "✓ Selesai."
echo ""
echo "Lokasi novel: $NOVEL_PATH"
echo "Framework   : NCF $VERSION"
echo ""
echo "Langkah berikutnya:"
echo "  1. cd \"$NOVEL_PATH\""
echo "  2. Buka di Claude Code atau editor pilihan"
echo "  3. Ke AI, bilang: \"Baca 00_SYSTEM/START.md lalu ikuti prosedurnya.\""
