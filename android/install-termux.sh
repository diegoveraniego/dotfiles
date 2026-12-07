#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

if ! command -v pkg >/dev/null 2>&1; then
  printf 'Este instalador debe ejecutarse dentro de Termux.\n' >&2
  exit 1
fi

profile_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
core_dir="$HOME/.config/emacs"

printf 'Instalando Emacs y herramientas de Doom en Termux...\n'
pkg install emacs git ripgrep fd clang make pkg-config gh syncthing

if [[ -e "$core_dir" ]]; then
  if [[ ! -x "$core_dir/bin/doom" ]]; then
    printf '%s existe pero no contiene bin/doom. Revísalo antes de continuar.\n' "$core_dir" >&2
    exit 1
  fi
else
  mkdir -p "$HOME/.config"
  git clone --depth 1 https://github.com/doomemacs/core "$core_dir"
fi

export DOOMDIR="$profile_dir"
if [[ -d "$core_dir/.local" ]]; then
  "$core_dir/bin/doom" sync
else
  "$core_dir/bin/doom" install
fi

printf '\nInstalación lista. Ejecuta %s/run.sh para abrir Emacs.\n' "$profile_dir"
printf 'Antes de abrir tus notas, configura ~/org o DOOM_ORG_DIR (ver README.md).\n'
