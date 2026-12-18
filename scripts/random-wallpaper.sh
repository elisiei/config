#!/usr/bin/env bash
set -euo pipefail
WALL_DIR="${HOME}/wallpapers"
if [[ ! -d "$WALL_DIR" ]]; then
  echo "random-wallpaper: directory not found: $WALL_DIR" >&2
  exit 0
fi
mapfile -t imgs < <(find "$WALL_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.bmp' \) | sort)
if [[ ${#imgs[@]} -eq 0 ]]; then
  echo "random-wallpaper: no images in $WALL_DIR" >&2
  exit 0
fi
pick="${imgs[$RANDOM % ${#imgs[@]}]}"
pkill swaybg 2>/dev/null || true
swaybg -i "$pick" -m fill >/dev/null 2>&1 &
