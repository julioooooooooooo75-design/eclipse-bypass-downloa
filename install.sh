#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
REPO="julioooooooooooo75-design/passer-termux"
BRANCH="main"
BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
APP_DIR="$HOME/.passer-termux"

pkg update -y
pkg install -y curl jq android-tools python coreutils
mkdir -p "$APP_DIR"
curl -fL "$BASE/eclipse_bypass.sh" -o "$APP_DIR/ECLIPSE-BYPASS"
chmod 700 "$APP_DIR/ECLIPSE-BYPASS"
exec bash "$APP_DIR/ECLIPSE-BYPASS"
