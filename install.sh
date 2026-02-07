#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WAYBAR_CONFIG="$HOME/.config/waybar/config.jsonc"
WAYBAR_STYLE="$HOME/.config/waybar/style.css"
MODULE_CONFIG="$HOME/.config/waybar/caffeinate-module.jsonc"
MODULE_STYLE="$HOME/.config/waybar/caffeinate-style.css"
BIN_DIR="$HOME/.local/bin"

echo "Installing Caffeinate..."

# Install scripts to ~/.local/bin
mkdir -p "$BIN_DIR"
cp "$SCRIPT_DIR/bin/caffeinate-toggle" "$BIN_DIR/caffeinate-toggle"
cp "$SCRIPT_DIR/bin/caffeinate-status" "$BIN_DIR/caffeinate-status"
chmod +x "$BIN_DIR/caffeinate-toggle" "$BIN_DIR/caffeinate-status"

# Install waybar module config and style
cp "$SCRIPT_DIR/config/caffeinate-module.jsonc" "$MODULE_CONFIG"
cp "$SCRIPT_DIR/config/caffeinate-style.css" "$MODULE_STYLE"

# Add custom/caffeinate to modules-right (before battery) if not already present
if ! grep -q '"custom/caffeinate"' "$WAYBAR_CONFIG"; then
  # Match "battery" at end of line (in modules array), not "battery": { (module definition)
  sed -i '/"battery" *$/i\    "custom/caffeinate",' "$WAYBAR_CONFIG"
fi

# Add include for module config if not already present
if ! grep -q 'caffeinate-module.jsonc' "$WAYBAR_CONFIG"; then
  if grep -q '"include"' "$WAYBAR_CONFIG"; then
    # Append to existing include array
    sed -i '/"include": \[/a\    "'"$MODULE_CONFIG"'",' "$WAYBAR_CONFIG"
  else
    # Create include array before the final closing brace
    sed -i '$ s/}/  ,"include": ["'"$MODULE_CONFIG"'"]\n}/' "$WAYBAR_CONFIG"
  fi
fi

# Add CSS import if not already present
if ! grep -q 'caffeinate-style.css' "$WAYBAR_STYLE"; then
  sed -i '1i\@import "caffeinate-style.css";' "$WAYBAR_STYLE"
fi

# Restart waybar to apply changes
omarchy-restart-waybar 2>/dev/null || true

echo "Caffeinate installed! Click the coffee cup icon in your waybar to toggle."
