#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

# Public distribution repository. The private source is published here by
# the GitHub Actions workflow after validating the source file.
REPO="julioooooooooooo75-design/eclipse-bypass-downloa"
BRANCH="main"
DIST_FILE="dist/ECLIPSE-BYPASS"
BASE="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
APP_DIR="$HOME/.passer-termux"
TARGET="$APP_DIR/ECLIPSE-BYPASS"
TMP_FILE="$APP_DIR/ECLIPSE-BYPASS.b64"
BIN="$PREFIX/bin/eclipse"

echo "[1/4] Instalando dependências..."
pkg update -y
pkg install -y curl coreutils android-tools

echo "[2/4] Baixando distribuição pública..."
mkdir -p "$APP_DIR"
curl -fL --retry 3 --retry-delay 2 "$BASE/$DIST_FILE" -o "$TMP_FILE"

echo "[3/4] Validando e instalando..."
base64 -d "$TMP_FILE" > "$TARGET"
rm -f "$TMP_FILE"
test -s "$TARGET"
chmod 700 "$TARGET"

echo "[4/4] Criando comando eclipse..."
cat > "$BIN" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash
exec bash "$HOME/.passer-termux/ECLIPSE-BYPASS" "$@"
EOF
chmod 700 "$BIN"
hash -r

echo "Instalação concluída. Execute: eclipse"
