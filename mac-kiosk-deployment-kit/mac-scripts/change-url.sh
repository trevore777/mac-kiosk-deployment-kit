#!/bin/bash
set -euo pipefail

CONFIG_FILE="$HOME/.classroom-kiosk.env"

if [[ ! -f "$CONFIG_FILE" ]]; then
  echo "No kiosk config found. Run install-kiosk.sh first."
  exit 1
fi

read -r -p "Enter the new full kiosk URL: " KIOSK_URL
if [[ ! "$KIOSK_URL" =~ ^https?:// ]]; then
  echo "URL must start with http:// or https://"
  exit 1
fi

cat > "$CONFIG_FILE" <<EOF2
KIOSK_URL="$KIOSK_URL"
EOF2
chmod 600 "$CONFIG_FILE"

echo "URL updated to: $KIOSK_URL"
