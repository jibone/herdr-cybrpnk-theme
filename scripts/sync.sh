#!/bin/sh
# Copy this repo's layout, theme and mods into the Herdr app home.
# Herdr redraws from those files within a second. Nothing is deleted there.
set -eu
repo="$(cd "$(dirname "$0")/.." && pwd)"
home="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"

for dir in layouts themes mods; do
  [ -d "$repo/$dir" ] || continue
  mkdir -p "$home/$dir"
  rsync -a --exclude '.DS_Store' "$repo/$dir/" "$home/$dir/"
done

status=0
if [ -d "$repo/mods" ]; then
  for mod in "$repo"/mods/*/; do
    [ -d "$mod" ] || continue
    herdr-app check "$home/mods/$(basename "$mod")" || status=1
  done
fi
for err in layout keys settings programs; do
  if [ -s "$home/$err.error" ]; then
    echo "$err.error:" >&2
    cat "$home/$err.error" >&2
    status=1
  fi
done
exit $status
