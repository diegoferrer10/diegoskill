#!/usr/bin/env bash
set -euo pipefail

# Instalador de diego-ferrer-skill (uso interno exclusivo para cerouno.do)

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"

MODE="symlink"
TARGETS=()

usage() {
  cat <<'EOF'
Uso: ./install.sh [OPCIONES]

Instala las 23 Agent Skills de diego-ferrer-skill en tus herramientas de IA.
Por defecto crea symlinks (recomendado para recibir actualizaciones con git pull).

Destinos (puedes combinar varios):
  --antigravity       Instala en ~/.gemini/config/skills (Antigravity / Gemini)
  --claude            Instala en ~/.claude/skills (Claude Code)
  --cursor            Instala en ~/.cursor/skills (Cursor)
  --codex             Instala en ~/.agents/skills (Codex / estándar .agents)
  --all               Instala en todos los destinos anteriores
  --target <ruta>     Instala en una carpeta personalizada

Modo de instalación:
  --symlink           Crea enlaces simbólicos (por defecto)
  --copy              Copia los archivos en lugar de crear enlaces simbólicos

Otras opciones:
  -h, --help          Muestra esta ayuda

Ejemplos:
  ./install.sh --antigravity
  ./install.sh --antigravity --cursor
  ./install.sh --all --copy
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --antigravity|--gemini)
      TARGETS+=("$HOME/.gemini/config/skills")
      shift
      ;;
    --claude)
      TARGETS+=("$HOME/.claude/skills")
      shift
      ;;
    --cursor)
      TARGETS+=("$HOME/.cursor/skills")
      shift
      ;;
    --codex|--agents)
      TARGETS+=("$HOME/.agents/skills")
      shift
      ;;
    --all)
      TARGETS+=(
        "$HOME/.gemini/config/skills"
        "$HOME/.claude/skills"
        "$HOME/.cursor/skills"
        "$HOME/.agents/skills"
      )
      shift
      ;;
    --target)
      if [[ -z "${2:-}" ]]; then
        echo "Error: --target requiere una ruta." >&2
        exit 1
      fi
      TARGETS+=("$2")
      shift 2
      ;;
    --copy)
      MODE="copy"
      shift
      ;;
    --symlink)
      MODE="symlink"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Opción desconocida: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ${#TARGETS[@]} -eq 0 ]]; then
  echo "No se especificó ningún destino. Usa --antigravity, --claude, --cursor, --codex, --all o --target <ruta>."
  echo ""
  usage
  exit 1
fi

install_to_target() {
  local target_dir="$1"
  mkdir -p "$target_dir"

  local count=0
  for skill_path in "$SKILLS_SRC"/*/; do
    [[ -f "$skill_path/SKILL.md" ]] || continue
    local skill_name
    skill_name="$(basename "$skill_path")"
    local dest="$target_dir/$skill_name"

    rm -rf "$dest"
    if [[ "$MODE" == "symlink" ]]; then
      ln -s "${skill_path%/}" "$dest"
    else
      cp -R "${skill_path%/}" "$dest"
    fi
    count=$((count + 1))
  done

  echo "✔ $count skills instaladas ($MODE) en: $target_dir"
}

echo "=== diego-ferrer-skill (cerouno.do) ==="
for target in "${TARGETS[@]}"; do
  install_to_target "$target"
done
echo "Listo. Reinicia o recarga tu agente si es necesario para detectar las nuevas skills."
