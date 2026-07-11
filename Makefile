STOW_PACKAGES := AstroNvim atuin bash bleachbit broot coderabbit earlyoom fastfetch fzf ghostty herdr KickstartNvim lazygit LazyVim LunarVim notekami NvChad Nvim starship tealdeer tmux wezterm yazi
STOW_TARGET ?= $(HOME)
WINDOWS_WEZTERM_CONFIG_REPO ?= /mnt/c/Users/Dev/.config/wezterm/config

.PHONY: help install install-wsl install-windows uninstall

help:
	@printf '%s\n' \
		'Available targets:' \
		'  make install          Install Unix/WSL dotfiles; in WSL, report Windows-native config ownership' \
		'  make install-wsl      Restow Unix/WSL dotfile packages into $$HOME' \
		'  make install-windows  Report Windows-native config ownership; WezTerm lives in $(WINDOWS_WEZTERM_CONFIG_REPO)' \
		'  make uninstall        Remove stowed Unix/WSL dotfile links from $$HOME'

install: install-wsl
	@if grep -qi microsoft /proc/version 2>/dev/null; then \
		$(MAKE) --no-print-directory install-windows; \
	else \
		printf '%s\n' 'Not running under WSL; skipping Windows-side configs.'; \
	fi

install-wsl:
	stow --dir "$(CURDIR)" --target "$(STOW_TARGET)" --restow $(STOW_PACKAGES)

install-windows:
	@WINDOWS_WEZTERM_CONFIG_REPO="$(WINDOWS_WEZTERM_CONFIG_REPO)" ./install-windows-configs.sh

uninstall:
	stow --dir "$(CURDIR)" --target "$(STOW_TARGET)" --delete $(STOW_PACKAGES)
