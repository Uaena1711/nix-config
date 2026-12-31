# Shortcuts for everyday changes. The first install uses ./install.sh.
.DEFAULT_GOAL := help
.PHONY: help home apps update pull dotfiles-pull push default-shell

help: ## List commands
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-15s %s\n", $$1, $$2}'

home: ## Apply your changes to this machine
	./install.sh

apps: ## Mac only: install the apps in users/mac/Brewfile
	brew bundle --file=users/mac/Brewfile

update: ## Get newer package versions, then apply
	nix flake update
	./install.sh

pull: ## Get the latest nix-config and its matching dotfiles
	git pull --recurse-submodules
	git submodule update --init

dotfiles-pull: ## Move to the newest dotfiles and commit that here
	git -C dotfiles switch main
	git -C dotfiles pull --ff-only
	git diff --quiet -- dotfiles || git commit -m "Update dotfiles" -- dotfiles

push: ## Push dotfiles, then nix-config
	git -C dotfiles push origin HEAD:main
	git push --recurse-submodules=check

default-shell: ## Make zsh your login shell (needs sudo)
	grep -qxF "$(HOME)/.nix-profile/bin/zsh" /etc/shells || echo "$(HOME)/.nix-profile/bin/zsh" | sudo tee -a /etc/shells
	sudo chsh -s "$(HOME)/.nix-profile/bin/zsh" "$$(id -un)"
