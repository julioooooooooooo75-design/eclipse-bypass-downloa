#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
# Distribution refresh trigger: 2026-12-30 bugreport/replay fixes — parser correction
REPO="julioooooooooooo75-design/eclipse-bypass-downloa"
BRANCH="main"
BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
APP_DIR="$HOME/.passer-termux"

pkg update -y
pkg install -y curl jq android-tools python coreutils
mkdir -p "$APP_DIR"
curl -fL "$BASE/dist/ECLIPSE-BYPASS" -o "$APP_DIR/ECLIPSE-BYPASS.b64"
base64 -d "$APP_DIR/ECLIPSE-BYPASS.b64" > "$APP_DIR/ECLIPSE-BYPASS.tmp"
bash -n "$APP_DIR/ECLIPSE-BYPASS.tmp"
mv "$APP_DIR/ECLIPSE-BYPASS.tmp" "$APP_DIR/ECLIPSE-BYPASS"
chmod 700 "$APP_DIR/ECLIPSE-BYPASS"
exec bash "$APP_DIR/ECLIPSE-BYPASS" </dev/tty
