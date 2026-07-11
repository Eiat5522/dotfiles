# Dotfiles

GNU Stow-managed dotfiles for Linux and WSL. Root install commands operate on the packages listed in `Makefile`; nested vendored projects keep their own tooling.

## Quick Start

```bash
git clone https://github.com/Eiat5522/dotfiles ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

`bootstrap.sh` checks for `make` and GNU Stow, then delegates to `make install`.

## Install Commands

```bash
make install          # Restow Unix/WSL packages; in WSL, report Windows-native config ownership
make install-wsl      # Restow Unix/WSL packages only
make install-windows  # Report Windows-native config ownership from WSL
make uninstall        # Remove stowed Unix/WSL links
```

To restow one package manually:

```bash
stow --dir "$PWD" --target "$HOME" --restow <package>
```

## Windows-Side Configs

Windows-only files should use a `.windows.*` or `.win.*` name so root `.stow-local-ignore` keeps them out of `$HOME`.

`install-windows-configs.sh` is intentionally narrow:

- It runs only from WSL.
- It does not copy Windows-side config files.
- It reports that the Windows-native WezTerm config is owned by `/mnt/c/Users/Dev/.config/wezterm/config`.
- It reports that the WSL-side WezTerm daemon config (`~/.wezterm.lua`) remains managed here via Stow.

Adding another Windows-side config requires both the source file and new explicit install logic in `install-windows-configs.sh`.

WezTerm is now split across repositories:

- This repo keeps only the WSL-side server/daemon config at `wezterm/.wezterm.lua`, stowed to `~/.wezterm.lua`.
- The Windows-native WezTerm client config (main `wezterm.lua` + backup `~/.wezterm.lua`) lives in a separate repo under `/mnt/c/Users/Dev/.config/wezterm/config`, intended to be managed with chezmoi templates.
- `~/.wezterm.lua` stays version-controlled here so WSL-side mux-server behavior can be managed from the dotfiles repo, independent of the Windows client repo.

## File Conventions

- Login-time Bash PATH and environment setup belongs in `bash/.bash_profile`.
- Interactive Bash behavior belongs in `bash/.bashrc`.
- Bash aliases belong in `bash/.bash_aliases`.
- Machine-local secrets and overrides belong outside the repo in `~/.bash_profile.local`.
- WSL-side WezTerm daemon config is `wezterm/.wezterm.lua` (stowed to `~/.wezterm.lua`); the Windows-native client config is managed in the separate Windows repo under `/mnt/c/Users/Dev/.config/wezterm/config`.

## Requirements

- GNU Stow
- make
- WSL, only for `make install-windows`
