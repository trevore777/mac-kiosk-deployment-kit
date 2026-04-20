#!/bin/bash
set -euo pipefail

CONFIG_FILE="$HOME/.classroom-kiosk.env"
CHROME_APP="/Applications/Google Chrome.app"
CHROME_BIN="$CHROME_APP/Contents/MacOS/Google Chrome"

if [[ ! -f "$CONFIG_FILE" ]]; then
  osascript -e 'display dialog "Missing ~/.classroom-kiosk.env. Run install-kiosk.sh first." buttons {"OK"} default button 1 with icon caution'
  exit 1
fi

# shellcheck disable=SC1090
source "$CONFIG_FILE"

if [[ -z "${KIOSK_URL:-}" ]]; then
  osascript -e 'display dialog "KIOSK_URL is missing in ~/.classroom-kiosk.env" buttons {"OK"} default button 1 with icon caution'
  exit 1
fi

if [[ ! -x "$CHROME_BIN" ]]; then
  osascript -e 'display dialog "Google Chrome is not installed in /Applications." buttons {"OK"} default button 1 with icon caution'
  exit 1
fi

/usr/bin/pkill -f "Google Chrome.*--classroom-kiosk" 2>/dev/null || true
sleep 1

open -na "$CHROME_APP" --args \
  --classroom-kiosk \
  --kiosk \
  --app="$KIOSK_URL" \
  --no-first-run \
  --disable-session-crashed-bubble \
  --disable-infobars \
  --disable-features=Translate,PasswordManagerOnboarding,AutofillServerCommunication \
  --incognito
