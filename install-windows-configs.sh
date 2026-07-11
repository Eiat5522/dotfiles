#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
windows_wezterm_config_repo="${WINDOWS_WEZTERM_CONFIG_REPO:-/mnt/c/Users/Dev/.config/wezterm/config}"

if ! grep -qi microsoft /proc/version 2>/dev/null; then
  printf '%s\n' 'Windows config ownership reporting is only available from WSL.' >&2
  exit 1
fi

printf '%s\n' 'No Windows-native WezTerm config is installed from this repo.'
printf 'Windows-native WezTerm config source of truth: %s\n' "$windows_wezterm_config_repo"
printf '%s\n' 'WSL-side WezTerm daemon config (~/.wezterm.lua) is no longer managed via Stow in this repo;' \
  'it has moved to the external WezTerm/chezmoi setup.'
