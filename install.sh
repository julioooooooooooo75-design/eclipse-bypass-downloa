#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
REPO="julioooooooooooo75-design/eclipse-bypass-downloa"
BRANCH="main"
BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
APP_DIR="$HOME/.passer-termux"
# Fetches the latest protected build from the distribution repository.
# Updated with the latest Android bugreport detection fix.

pkg update -y
pkg install -y curl jq android-tools python coreutils
mkdir -p "$APP_DIR"
curl -fL "$BASE/dist/ECLIPSE-BYPASS" -o "$APP_DIR/ECLIPSE-BYPASS"
chmod 700 "$APP_DIR/ECLIPSE-BYPASS"
exec bash "$APP_DIR/ECLIPSE-BYPASS" </dev/tty
