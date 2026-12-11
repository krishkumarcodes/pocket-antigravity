#!/usr/bin/env bash
# Cool ASCII banner script for Pocket Antigravity Termux installation.
# Automatically removes itself when executed outside a git checkout.
set -euo pipefail

cleanup_self() {
  local self="${BASH_SOURCE[0]:-}"
  if [[ -n "$self" && -f "$self" && "${SHOWDN_KEEP:-0}" != "1" ]]; then
    local parent_dir
    parent_dir="$(cd "$(dirname "$self")" 2>/dev/null && pwd || true)"
    if [[ -n "$parent_dir" && ! -d "${parent_dir}/.git" ]]; then
      rm -f -- "$self" 2>/dev/null || true
    fi
  fi
}
trap cleanup_self EXIT

GREEN="\033[1;38;2;0;255;65m"
CYAN="\033[1;36m"
DIM="\033[2m"
RESET="\033[0m"

if [[ ! -t 1 && "${FORCE_COLOR:-0}" != "1" ]]; then
  GREEN="" CYAN="" DIM="" RESET=""
fi

printf "\n%b" "$GREEN"
cat <<'EOF'
  ____    _                              _
 / ___|  | |__     ___   __      __   __| |  _ __
 \___ \  | '_ \   / _ \  \ \ /\ / /  / _` | | '_ \
  ___) | | | | | | (_) |  \ V  V /  | (_| | | | | |
 |____/  |_| |_|  \___/    \_/\_/    \__,_| |_| |_|
EOF
printf "%b" "$RESET"
printf " %b───────────────────────────────────────%b\n" "$DIM" "$RESET"
printf " %bPocket Antigravity%b %b• Showdn Edition%b\n\n" "$CYAN" "$RESET" "$DIM" "$RESET"
