#!/bin/bash
set -e

WAYBAR_CONFIG="$HOME/.config/waybar/config.jsonc"
WAYBAR_STYLE="$HOME/.config/waybar/style.css"
MODULE_CONFIG="$HOME/.config/waybar/caffeinate-module.jsonc"
MODULE_STYLE="$HOME/.config/waybar/caffeinate-style.css"
BIN_DIR="$HOME/.local/bin"

echo "Uninstalling Caffeinate..."

# Remove scripts
rm -f "$BIN_DIR/caffeinate-toggle" "$BIN_DIR/caffeinate-status"

# Remove waybar module config and style files
rm -f "$MODULE_CONFIG" "$MODULE_STYLE"

# Remove custom/caffeinate from modules-right
sed -i '/"custom\/caffeinate",\?/d' "$WAYBAR_CONFIG"

# Remove include reference
sed -i '/caffeinate-module.jsonc/d' "$WAYBAR_CONFIG"

# Remove CSS import
sed -i '/caffeinate-style.css/d' "$WAYBAR_STYLE"

# Restart waybar to apply changes
omarchy-restart-waybar 2>/dev/null || true

echo "Caffeinate uninstalled."
