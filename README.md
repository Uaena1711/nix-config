# nix-config

Sets up a new Linux laptop or Apple Silicon Mac with my command-line tools and shell settings, using one command.

- **Nix + Home Manager** install the tools.
- **`dotfiles/`** holds the settings for Neovim, tmux, zsh, Alacritty and herdr. It is a git submodule: [Uaena1711/dotfiles](https://github.com/Uaena1711/dotfiles).
- **mise** manages the tools whose version changes per project: node, python, terraform, kubectl and helm.

## Install

You need `sudo` access and about 20 GB of free disk space.

**1. Get the basics.** On Ubuntu or Debian:

```sh
sudo apt update && sudo apt install -y git curl xz-utils gh
```

On a Mac, install [Homebrew](https://brew.sh), follow the two "Next steps" commands it prints, then:

```sh
brew install gh
```

**2. Install everything**, as your normal user (not root):

```sh
gh auth login    # both repos are private, so sign in first
gh auth setup-git
gh repo clone Uaena1711/nix-config ~/nix-config -- --recurse-submodules
cd ~/nix-config
./install.sh
```

The first run downloads several GB. If a file such as `~/.zshrc` already exists, it is renamed to `*.backup`.

Keep the folder afterwards: your settings link to it. If you move it, run `./install.sh` again.

## After installing

1. **Open a new terminal.**
2. **Set your git name and email.** They stay out of this repo:
   ```sh
   git config --file ~/.gitconfig.local user.name "Your Name"
   git config --file ~/.gitconfig.local user.email "you@example.com"
   ```
3. **Linux only: make zsh your default shell** (Macs already use zsh), then log out and back in:
   ```sh
   make default-shell
   ```
4. **Mac only: install your apps** with `make apps`. Edit `users/mac/Brewfile` first if you want fewer.
5. **Open Alacritty and run `herdr`.** The prompt works as is; `p10k configure` changes its style.
6. **Sign in:** `glab auth login`, `aws configure sso`, `gcloud auth login`, `claude`
7. **Open `nvim` once** and let it download its plugins. The first time takes a few minutes, because it also builds Go tools.

## Everyday use

| I want to | Do this |
|---|---|
| See the shortcuts | `make` |
| Add or remove a tool | Edit `modules/packages/*.nix`, then `make home` |
| Turn a program's setup off | Set `within.<name>.enable = false` in `users/common.nix`, then `make home` |
| Add or remove a Mac app | Edit `users/mac/Brewfile`, then `make apps` (removing also needs `brew uninstall`) |
| Find a package name | <https://search.nixos.org/packages> |
| Update everything from Nix | `make update` |
| Undo an update | `git checkout flake.lock`, then `make home` |
| Change a default version | `mise use -g node@24` |
| Use another version in one project | `cd project && mise use terraform@1.9.8` |
| Try a tool without installing it | `nix shell nixpkgs#htop` |
| Free disk space | `nix-collect-garbage -d` (also deletes old versions you could roll back to) |

Commit `flake.lock` and `mise/config.toml` after changing them, so the next machine gets the same versions.

### Changing your dotfiles

Files in `dotfiles/` are linked into `~/.config`, so edits apply when you reload the program. The tmux `main.conf` and `status.conf` files also need `make home`.

```sh
cd ~/nix-config/dotfiles
git switch main                       # once per clone
git commit -am "Change nvim theme"
cd .. && git commit -am "Update dotfiles"
make push                             # pushes both repos
```

On another machine: `make pull && make home`.

## What's where

```text
install.sh              installs Nix, applies everything; safe to run again
Makefile                shortcuts for everyday changes
flake.nix, flake.lock   where packages come from, and their exact versions
mise/config.toml        default node, python, terraform, kubectl, helm
users/common.nix        what every machine gets
users/laptop/           Linux only
users/mac/              Mac only, including the Brewfile for apps
modules/packages/       tool lists: core, devops, dev, extras (empty for now)
modules/home-manager/   one file per program: zsh, tmux, neovim, alacritty, herdr, git, mise
dotfiles/               the settings themselves (submodule)
```

`install.sh` picks Linux or Mac by itself. Put anything only one of them needs in `users/laptop/laptop.nix` or `users/mac/mac.nix`.

## Install these separately on Linux

Nix is a poor fit on ordinary Linux for system services and most graphical apps, so use your distro, Flatpak or the vendor's site:

- **Docker Engine:** <https://docs.docker.com/engine/install/>
- **VPN:** NetBird, Cloudflare WARP, OpenVPN
- **Apps:** a browser, VS Code, Cursor, Zed, Postman, Lens, Burp Suite, draw.io, OBS, VLC, CopyQ, Zoom

## Private settings

Never commit secrets here. Put machine-specific or private settings in `~/.config/zsh/local.zsh`, which is loaded automatically. Move SSH keys and cloud credentials separately, or create new ones.

## Notes

- `install.sh` runs `non-nixos-gpu-setup` with sudo so Alacritty can use the graphics card. With the proprietary Nvidia driver, also set `targets.genericLinux.gpu.nvidia` ([guide](https://github.com/nix-community/home-manager/blob/master/docs/manual/usage/gpu-non-nixos.md)).
- `terraform`, `node` and the other mise tools use prebuilt binaries. On full NixOS, some need `programs.nix-ld.enable = true`.
- Intel Macs are not supported.
- On a Mac that already has settings, move `~/.tmux.conf` away first: tmux reads it before the new one. Tools you installed with Homebrew stay, but the Nix ones are used first.
- The folder layout follows [kunkka19xx/nix](https://github.com/kunkka19xx/nix).
