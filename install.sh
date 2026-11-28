#!/usr/bin/env bash
set -euo pipefail

# Instalador portable (Linux / macOS) para Agentes Globales de Antigravity.
# Enlaza automáticamente todos los agentes y skills de este repositorio en ~/.gemini/config/.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_BASE="${HOME}/.gemini/config"
TARGET_AGENTS="${TARGET_BASE}/agents"
TARGET_SKILLS="${TARGET_BASE}/skills"

UNINSTALL=false
if [[ "${1:-}" == "--uninstall" ]]; then
  UNINSTALL=true
fi

link_dir() {
  local src="$1"
  local dst="$2"
  local name
  name="$(basename "$src")"

  if [[ "$UNINSTALL" == true ]]; then
    if [[ -L "$dst" ]]; then
      local current_target
      current_target="$(readlink "$dst")"
      if [[ "$current_target" == "$src" ]]; then
        rm "$dst"
        echo "  [eliminado] $dst"
      else
        echo "  [omitido]   $dst apunta a otro destino ($current_target)"
      fi
    fi
    return
  fi

  if [[ -e "$dst" && ! -L "$dst" ]]; then
    local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "  [respaldo]  $dst existe y no es symlink -> movido a $backup"
    mv "$dst" "$backup"
  fi

  ln -sfn "$src" "$dst"
  echo "  [enlazado]  $name -> $src"
}

if [[ "$UNINSTALL" == true ]]; then
  echo "Desinstalando enlaces de agentes y skills de: $REPO_DIR"
else
  echo "Instalando agentes y skills globales desde: $REPO_DIR"
  mkdir -p "$TARGET_AGENTS" "$TARGET_SKILLS"
fi

echo ""
echo "Agentes:"
for dir in "$REPO_DIR"/agents/*/; do
  [[ -d "$dir" ]] || continue
  dir="${dir%/}"
  link_dir "$dir" "$TARGET_AGENTS/$(basename "$dir")"
done

echo ""
echo "Skills:"
for dir in "$REPO_DIR"/skills/*/; do
  [[ -d "$dir" ]] || continue
  dir="${dir%/}"
  link_dir "$dir" "$TARGET_SKILLS/$(basename "$dir")"
done

echo ""
if [[ "$UNINSTALL" == true ]]; then
  echo "Desinstalación completada."
else
  echo "Instalación completada."
  if command -v agy >/dev/null 2>&1; then
    echo ""
    echo "Verificando descubrimiento con 'agy agents':"
    agy agents
  else
    echo "Nota: no se encontró 'agy' en PATH; los enlaces en $TARGET_BASE quedaron listos para Antigravity."
  fi
fi
