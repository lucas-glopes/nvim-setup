#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$REPO_DIR/scripts/arduino-cli-quiet.sh"
DEST="$HOME/.local/bin/arduino-cli-quiet"

mkdir -p "$HOME/.local/bin"
chmod +x "$SRC"
ln -sfn "$SRC" "$DEST"

echo "Link criado: $DEST -> $SRC"
if command -v arduino-cli >/dev/null 2>&1; then
  arduino-cli version
else
  echo "Aviso: arduino-cli não encontrado no PATH (esperado em ~/.local/bin/arduino-cli)."
fi
