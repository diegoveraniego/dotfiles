#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

export DOOMDIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
if [[ ! -d "${DOOM_ORG_DIR:-$HOME/org}" ]]; then
  printf 'Aviso: no encuentro tus notas en %s\n' "${DOOM_ORG_DIR:-$HOME/org}" >&2
fi
exec emacs -nw "$@"
