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
make install          # Restow Unix/WSL packages; also run Windows copy step in WSL
make install-wsl      # Restow Unix/WSL packages only
make install-windows  # Copy Windows-side configs from WSL into the Windows home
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
- It detects the Windows profile path through `cmd.exe`.
- It targets `$WINDOWS_USER` under `/mnt/c/Users` when that variable is set, otherwise the detected Windows profile path.
- It refuses to copy a symlinked source file.
- It currently does not install any WezTerm Windows config from this repo.

Adding another Windows-side config requires both the source file and an explicit copy entry in `install-windows-configs.sh`.

WezTerm is now split across repositories:

- This repo only keeps the WSL-side `~/.wezterm.lua` entrypoint at `wezterm/.wezterm.lua`.
- The Windows-native WezTerm config now lives in a separate repo under `/mnt/c/Users/Dev/.config/wezterm/config`.
- `~/.wezterm.lua` remains version-controlled here so WSL-side mux-server behavior can still be managed from the dotfiles repo.

## File Conventions

- Login-time Bash PATH and environment setup belongs in `bash/.bash_profile`.
- Interactive Bash behavior belongs in `bash/.bashrc`.
- Bash aliases belong in `bash/.bash_aliases`.
- Machine-local secrets and overrides belong outside the repo in `~/.bash_profile.local`.
- Linux/WSL WezTerm config is `wezterm/.wezterm.lua`; the Windows-native WezTerm config is managed in the separate Windows repo under `/mnt/c/Users/Dev/.config/wezterm/config`.

## Requirements

- GNU Stow
- make
- WSL, only for `make install-windows`
