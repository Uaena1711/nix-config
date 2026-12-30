# nix-config

Sets up a new Linux laptop (or Apple Silicon Mac) with my command-line tools and shell settings, using one command.

- **Nix + Home Manager** install the tools and settings.
- **mise** manages the tools whose version changes per project: node, python, terraform, kubectl and helm.

## Install

You need `git`, `curl`, `gh`, `sudo` access and about 20 GB of free disk space. On Ubuntu or Debian:

```sh
sudo apt update && sudo apt install -y git curl xz-utils gh
```

Then, as your normal user (not root):

```sh
gh auth login    # this repo is private, so sign in first
gh repo clone Uaena1711/nix-config ~/nix-config
cd ~/nix-config
./install.sh
```

The first run downloads several GB. If a file such as `~/.config/fish/config.fish` already exists, it is renamed to `*.backup`.

Keep the folder afterwards: mise's settings link to it.

## After installing

1. **Open a new terminal.**
2. **Set your git name and email.** They stay out of this repo:
   ```sh
   git config --file ~/.gitconfig.local user.name "Your Name"
   git config --file ~/.gitconfig.local user.email "you@example.com"
   ```
3. **Make fish your default shell**, then log out and back in:
   ```sh
   echo "$HOME/.nix-profile/bin/fish" | sudo tee -a /etc/shells
   chsh -s "$HOME/.nix-profile/bin/fish"
   ```
4. **Choose a prompt style** (in fish): `tide configure`
5. **Sign in:** `glab auth login`, `aws configure sso`, `gcloud auth login`, `claude`
6. **Add your Neovim config**, if you keep it in another repo: link or clone it to `~/.config/nvim`.

## Everyday use

| I want to | Do this |
|---|---|
| Add or remove a tool | Edit `home/packages/*.nix`, then run `./install.sh` |
| Find a package name | <https://search.nixos.org/packages> |
| Update everything from Nix | `nix flake update`, then `./install.sh` |
| Undo an update | `git checkout flake.lock`, then `./install.sh` |
| Change a default version | `mise use -g node@24` |
| Use another version in one project | `cd project && mise use terraform@1.9.8` |
| Try a tool without installing it | `nix shell nixpkgs#htop` |
| Free disk space | `nix-collect-garbage -d` (also deletes old versions you could roll back to) |

Commit `flake.lock` and `mise/config.toml` after changing them, so the next machine gets the same versions.

## What's where

```text
install.sh             installs Nix, applies everything; safe to run again
flake.nix, flake.lock  where packages come from, and their exact versions
mise/config.toml       default node, python, terraform, kubectl, helm
home/
  packages/core.nix    everyday CLI tools
  packages/devops.nix  cloud, Kubernetes, infrastructure
  packages/dev.nix     languages, linters, coding agents
  packages/extras.nix  large tools; comment out in home/default.nix to skip
  shell.nix            fish, aliases, fzf
  tmux.nix  git.nix  terminal.nix  mise.nix
```

## Install these separately

Nix is a poor fit on ordinary Linux for system services and graphical apps, so use your distro, Flatpak or the vendor's site:

- **Docker Engine:** <https://docs.docker.com/engine/install/>
- **VPN:** NetBird, Cloudflare WARP, OpenVPN
- **Apps:** Alacritty (its settings are included), a browser, VS Code, Cursor, Zed, DBeaver, Postman, Lens, MongoDB Compass, Burp Suite, draw.io, OBS, VLC, CopyQ, Zoom

## Private settings

Never commit secrets here. Put machine-specific or private settings in `~/.config/fish/local.fish`, which is loaded automatically. Move SSH keys and cloud credentials separately, or create new ones.

## Notes

- `terraform`, `node` and the other mise tools use prebuilt binaries. On full NixOS, some need `programs.nix-ld.enable = true`.
- On a Mac, a few packages may compile from source, which can be slow. Changing `nixos-26.11` to `nixpkgs-26.11-darwin` in `flake.nix` usually avoids this.
