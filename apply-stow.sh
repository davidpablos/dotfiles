#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Activa los paquetes GNU stow del host de forma segura (con backup previo).
# Uso:
#   ./apply-stow.sh                       # aplica todos los paquetes por defecto
#   ./apply-stow.sh zsh starship kitty    # aplica solo los indicados
# ==============================================================================

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_PKGS=(zsh starship kitty tmux yazi btop cosmic nvim vscode)
if (( $# > 0 )); then
  PKGS=("$@")
else
  PKGS=("${DEFAULT_PKGS[@]}")
fi

if ! command -v stow >/dev/null 2>&1; then
  echo "ERROR: GNU stow no está instalado. Instálalo primero con:" >&2
  echo "  sudo pacman -S --needed stow" >&2
  exit 1
fi

BACKUP_DIR="${HOME}/backups/pre-stow-$(date +%Y%m%d-%H%M%S)"
BACKUP_CREATED=false

backup_and_remove() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    if [[ "$BACKUP_CREATED" == false ]]; then
      mkdir -p "$BACKUP_DIR"
      BACKUP_CREATED=true
    fi
    local rel="${target#${HOME}/}"
    mkdir -p "$(dirname "${BACKUP_DIR}/${rel}")"
    mv "$target" "${BACKUP_DIR}/${rel}"
    echo "  [backup] ${target} -> ${BACKUP_DIR}/${rel}"
  fi
}

echo "==> Preparando destinos antes de ejecutar stow (paquetes: ${PKGS[*]})"

# Asegurar que ~/.config y ~/.config/cosmic existan como directorios reales
# para que stow solo enlace los subdirectorios/ficheros de cada paquete.
mkdir -p "${HOME}/.config/cosmic"

for pkg in "${PKGS[@]}"; do
  case "$pkg" in
    zsh)
      backup_and_remove "${HOME}/.zshrc"
      ;;
    starship)
      backup_and_remove "${HOME}/.config/starship.toml"
      ;;
    kitty)
      backup_and_remove "${HOME}/.config/kitty"
      ;;
    tmux)
      backup_and_remove "${HOME}/.tmux.conf"
      ;;
    yazi)
      backup_and_remove "${HOME}/.config/yazi"
      ;;
    btop)
      backup_and_remove "${HOME}/.config/btop/btop.conf"
      ;;
    nvim)
      backup_and_remove "${HOME}/.config/nvim"
      ;;
    vscode)
      backup_and_remove "${HOME}/.config/Code - OSS/User/settings.json"
      ;;
    cosmic)
      for d in "${REPO_DIR}/cosmic/.config/cosmic/"*; do
        [[ -d "$d" ]] || continue
        name="$(basename "$d")"
        backup_and_remove "${HOME}/.config/cosmic/${name}"
      done
      ;;
  esac
done

echo "==> Ejecutando stow -R -v -d ${REPO_DIR} -t ${HOME} ${PKGS[*]}"
stow -R -v -d "$REPO_DIR" -t "$HOME" "${PKGS[@]}"

echo ""
echo "==> Verificación de symlinks creados:"
for p in \
  "${HOME}/.zshrc" \
  "${HOME}/.config/starship.toml" \
  "${HOME}/.config/kitty" \
  "${HOME}/.tmux.conf" \
  "${HOME}/.config/yazi" \
  "${HOME}/.config/btop/btop.conf" \
  "${HOME}/.config/cosmic/com.system76.CosmicSettings.Shortcuts"; do
  [[ -e "$p" || -L "$p" ]] && ls -ld "$p"
done

if [[ "$BACKUP_CREATED" == true ]]; then
  echo ""
  echo "Backup de los ficheros previos guardado en: ${BACKUP_DIR}"
fi
echo "Listo."
