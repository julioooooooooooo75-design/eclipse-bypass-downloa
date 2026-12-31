#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

REPO="julioooooooooooo75-design/passer-termux"
BRANCH="main"
BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
APP_DIR="$HOME/.passer-termux"

echo "[*] Instalando dependências..."
pkg update -y
pkg install -y curl jq android-tools python coreutils

echo "[*] Preparando diretório $APP_DIR..."
mkdir -p "$APP_DIR"

echo "[*] Baixando eclipse_bypass.sh..."
curl -fL "$BASE/eclipse_bypass.sh" -o "$APP_DIR/ECLIPSE-BYPASS"
chmod 700 "$APP_DIR/ECLIPSE-BYPASS"

echo "[*] Criando alias 'eclipse'..."
if ! grep -q "alias eclipse=" "$HOME/.bashrc" 2>/dev/null; then
  echo 'alias eclipse="$HOME/.passer-termux/ECLIPSE-BYPASS"' >> "$HOME/.bashrc"
fi

echo "[*] Iniciando ECLIPSE BYPASS..."
exec bash "$APP_DIR/ECLIPSE-BYPASS"
