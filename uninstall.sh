#!/bin/zsh
# Stop and remove the NeverLate LaunchAgent for this Mac user.
set -euo pipefail

LABEL="com.neverlate"
OLD_LABELS=("com.meeting-gap-alert")
UID_NUM="$(id -u)"

for L in "$LABEL" "${OLD_LABELS[@]}"; do
  launchctl bootout "gui/${UID_NUM}/${L}" 2>/dev/null || true
  launchctl unload "$HOME/Library/LaunchAgents/${L}.plist" 2>/dev/null || true
  rm -f "$HOME/Library/LaunchAgents/${L}.plist"
done

echo "Uninstalled NeverLate LaunchAgent."
launchctl list | grep -E 'neverlate|meeting-gap' || echo "(none running)"
