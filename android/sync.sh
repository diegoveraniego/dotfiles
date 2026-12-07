#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

export DOOMDIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
exec "$HOME/.config/emacs/bin/doom" sync "$@"
