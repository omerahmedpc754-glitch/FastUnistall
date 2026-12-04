#!/bin/bash
# Fast Uninstall: one-step setup
# Adds Fast Uninstall to the app menu, so nothing is typed by hand.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/fast-uninstall"
ICON_SRC="$SCRIPT_DIR/fast-uninstall.svg"
APP_DIR="$HOME/.local/share/fast-uninstall"
ICON_DEST="$HOME/.local/share/icons/fast-uninstall.svg"
LAUNCHER="$HOME/.local/share/applications/fast-uninstall.desktop"

if [ ! -f "$SOURCE" ]; then
  echo "Could not find fast-uninstall next to setup.sh."
  echo "Make sure both files are in the same folder."
  read -r -p "Press Enter to close."
  exit 1
fi

echo "Fast Uninstall: setting up..."

# The windows need zenity.
if ! command -v zenity >/dev/null 2>&1; then
  echo "Installing zenity (asks for your password once)..."
  sudo apt install -y zenity
fi

mkdir -p "$APP_DIR" "$(dirname "$LAUNCHER")" "$(dirname "$ICON_DEST")"
cp "$SOURCE" "$APP_DIR/fast-uninstall"
chmod +x "$APP_DIR/fast-uninstall"

# The icon: falls back to the system trash icon if the file is missing.
if [ -f "$ICON_SRC" ]; then
  cp "$ICON_SRC" "$ICON_DEST"
fi
[ -f "$ICON_DEST" ] || ICON_DEST="edit-delete"

cat > "$LAUNCHER" <<EOF
[Desktop Entry]
Type=Application
Name=Fast Uninstall
Comment=Pick an app and uninstall it
Exec=$APP_DIR/fast-uninstall
Icon=$ICON_DEST
Terminal=false
Categories=System;Utility;
EOF

update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1

echo ""
echo "Done! Open the app menu and search for Fast Uninstall."
read -r -p "Press Enter to close."
