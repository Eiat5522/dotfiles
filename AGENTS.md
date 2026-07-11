# AGENTS

## Repo Shape
- This is a GNU Stow dotfiles repo. The root installable packages are the `STOW_PACKAGES` listed in `Makefile`, not every top-level directory.
- Some packages vendor full upstream projects under their stowed paths (for example `yazi/.config/yazi`, `earlyoom/.config/earlyoom`, `fzf/.config/.fzf`). Root commands only manage installation into `$HOME`; use nested project tooling only when you are intentionally editing those embedded projects.

## Source Of Truth
- Prefer the later definitions in `Makefile` and `install-windows-configs.sh` over `README.md` or `bootstrap.sh`.
- `Makefile` contains duplicated old targets at the top; `make` prints override warnings, but the later targets are the effective ones.
- `bootstrap.sh` currently fails `bash -n bootstrap.sh` with `syntax error: unexpected end of file`. Do not trust it as the primary verification path unless you are fixing that script.

## Commands
- Main install path: `make install`
- Linux/WSL restow only: `make install-wsl`
- Single-package restow: `stow --dir "$PWD" --target "$HOME" --restow <package>`
- Remove stowed links: `make uninstall`
- WSL-only Windows ownership report: `make install-windows`

## Windows Configs
- Root `.stow-local-ignore` excludes `*.windows.*` and `*.win.*`; keep Windows-only files using that naming so Stow does not link them into `$HOME`.
- Adding a Windows-only config is not enough by itself: add explicit install logic to `install-windows-configs.sh`.
- `install-windows-configs.sh` reports the current ownership split; it does not copy Windows-side config files today.
- The Windows-native WezTerm setup lives in a separate repo under `/mnt/c/Users/Dev/.config/wezterm/config`.

## WezTerm Split
- This repo keeps only the WSL-side server/daemon config: `wezterm/.wezterm.lua` → `~/.wezterm.lua` (stowed).
- The Windows-native client config (main `wezterm.lua` + backup `~/.wezterm.lua`) lives in the separate Windows repo and is intended for chezmoi-managed environments.
- The `wezterm` stow package contains only `.wezterm.lua`; the home symlink must stay **relative** (stow recreates it relative on restow). The earlier absolute symlink tripped a GNU Stow 2.3.1 "Absolute/relative mismatch" bug that aborted `make install-wsl` for every package after `wezterm`.

## High-Signal File Conventions
- Bash split is intentional: login-time PATH/env setup belongs in `bash/.bash_profile`; interactive behavior belongs in `bash/.bashrc`; aliases belong in `bash/.bash_aliases`.
- Keep machine-local secrets or overrides out of the repo via `~/.bash_profile.local`, which `bash/.bash_profile` sources if present.
- WezTerm is split by repo: edit `wezterm/.wezterm.lua` here for Linux/WSL behavior, and edit the Windows-native config in the separate repo under `/mnt/c/Users/Dev/.config/wezterm/config`.

## Verification
- There is no repo-wide test/lint/typecheck harness at the root.
- Verify the narrowest surface you changed: `make install-wsl` for stowed Unix files, `make install-windows` for Windows ownership messaging.
- For shell changes, also run syntax checks on the touched script or config (`bash -n` for Bash files, `sh -n` for POSIX sh files).
