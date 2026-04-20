#!/bin/bash
set -euo pipefail

PLIST_PATH="$HOME/Library/LaunchAgents/com.classroom.kiosk.plist"
TARGET_SCRIPT="$HOME/.local/bin/classroom-kiosk-launch.sh"
CONFIG_FILE="$HOME/.classroom-kiosk.env"

launchctl unload "$PLIST_PATH" 2>/dev/null || true
rm -f "$PLIST_PATH" "$TARGET_SCRIPT" "$CONFIG_FILE"
/usr/bin/pkill -f "Google Chrome.*--classroom-kiosk" 2>/dev/null || true

echo "Classroom kiosk removed for this user."
