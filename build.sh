#!/usr/bin/env bash
# Build OrangeFox R12 for the Samsung Galaxy A52 5G (SM-A526B, a52xq).
# Usage: ./build.sh [fox_dir]   (default: $HOME/fox_12.1)
set -euo pipefail

FOX_DIR="${1:-$HOME/fox_12.1}"
TREE_DIR="$(cd "$(dirname "$0")" && pwd)"

# 1. Sync the OrangeFox 12.1 source (about 34 GB).
if [ ! -f "$FOX_DIR/build/envsetup.sh" ]; then
  SYNC_DIR="$(mktemp -d)"
  git clone --depth=1 https://gitlab.com/OrangeFox/sync.git "$SYNC_DIR/sync"
  (cd "$SYNC_DIR/sync" && ./orangefox_sync.sh --branch 12.1 --path "$FOX_DIR")
fi

# 2. Put this device tree in place.
mkdir -p "$FOX_DIR/device/samsung"
rsync -a --delete --exclude .git --exclude build.sh --exclude README.md \
  "$TREE_DIR/" "$FOX_DIR/device/samsung/a52xq/"

# 3. Build.
cd "$FOX_DIR"
export ALLOW_MISSING_DEPENDENCIES=true FOX_BUILD_DEVICE=a52xq LC_ALL=C \
       OF_DISABLE_MIUI_SPECIFIC_FEATURES=1 USE_CCACHE=0
set +u
source build/envsetup.sh
lunch twrp_a52xq-eng
mka adbd recoveryimage

# 4. Make an Odin package (AP slot).
OUT="$FOX_DIR/out/target/product/a52xq"
IMG="$(ls "$OUT"/OrangeFox-*-a52xq.img | head -n1)"
TMP="$(mktemp -d)"
lz4 -B6 --content-size -f "$IMG" "$TMP/recovery.img.lz4"
tar -H ustar -C "$TMP" -cf "${IMG%.img}-Odin.tar" recovery.img.lz4
ls -lh "$OUT"/OrangeFox-*
