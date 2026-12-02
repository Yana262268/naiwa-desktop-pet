#!/bin/bash
set -euo pipefail
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="$HOME/Library/Application Support/NaiwaDance"
APP_DIR="$INSTALL_DIR/奶娃跳舞.app"
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR/Contents/MacOS" "$APP_DIR/Contents/Resources/Frames"
cp "$REPO_DIR/Info.plist" "$APP_DIR/Contents/Info.plist"
cp "$REPO_DIR/NaiwaDance" "$APP_DIR/Contents/MacOS/NaiwaDance"
cp "$REPO_DIR"/frames/*.png "$APP_DIR/Contents/Resources/Frames/"
chmod +x "$APP_DIR/Contents/MacOS/NaiwaDance"
codesign --force --deep --sign - "$APP_DIR" >/dev/null 2>&1 || true
open "$APP_DIR"
echo '奶娃已安装并启动'
