#!/bin/bash
# Deploy a widget to the desktop
# Usage: ./deploy.sh widgets/my-widget.jsx
#        ./deploy.sh --all

set -e

WIDGET_DIR="$HOME/Library/Application Support/Übersicht/widgets"
mkdir -p "$WIDGET_DIR"

if [ "$1" = "--all" ]; then
  for f in widgets/*.jsx; do
    [ -f "$f" ] || continue
    cp "$f" "$WIDGET_DIR/"
    echo "Deployed: $(basename "$f")"
  done
elif [ -n "$1" ] && [ -f "$1" ]; then
  cp "$1" "$WIDGET_DIR/"
  echo "Deployed: $(basename "$1")"
else
  echo "Usage:"
  echo "  ./deploy.sh widgets/my-widget.jsx   # deploy one"
  echo "  ./deploy.sh --all                   # deploy all"
  exit 1
fi

osascript -e 'tell application "Übersicht" to refresh' 2>/dev/null || true
echo "Done."
