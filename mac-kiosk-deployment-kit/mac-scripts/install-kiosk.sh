#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_SCRIPT="$HOME/.local/bin/classroom-kiosk-launch.sh"
PLIST_PATH="$HOME/Library/LaunchAgents/com.classroom.kiosk.plist"
CONFIG_FILE="$HOME/.classroom-kiosk.env"

mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/Library/LaunchAgents"

read -r -p "Enter the full kiosk URL (for example https://your-app.vercel.app): " KIOSK_URL

if [[ ! "$KIOSK_URL" =~ ^https?:// ]]; then
  echo "URL must start with http:// or https://"
  exit 1
fi

cat > "$CONFIG_FILE" <<EOF2
KIOSK_URL="$KIOSK_URL"
EOF2
chmod 600 "$CONFIG_FILE"

cp "$SCRIPT_DIR/kiosk-launch.sh" "$TARGET_SCRIPT"
chmod +x "$TARGET_SCRIPT"

cat > "$PLIST_PATH" <<EOF2
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.classroom.kiosk</string>
  <key>ProgramArguments</key>
  <array>
    <string>$TARGET_SCRIPT</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
  <key>KeepAlive</key>
  <false/>
  <key>StandardOutPath</key>
  <string>$HOME/Library/Logs/classroom-kiosk.log</string>
  <key>StandardErrorPath</key>
  <string>$HOME/Library/Logs/classroom-kiosk.err</string>
</dict>
</plist>
EOF2

launchctl unload "$PLIST_PATH" 2>/dev/null || true
launchctl load "$PLIST_PATH"

osascript -e 'display dialog "Classroom kiosk installed. It will auto-start at login for this user." buttons {"OK"} default button 1'
echo "Installed. Start now with: $TARGET_SCRIPT"
