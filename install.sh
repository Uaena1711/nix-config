#!/usr/bin/env bash
# Sets up this machine. Safe to run again: it also applies any changes you make.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$(id -u)" -eq 0 ]; then
  echo "Run this as your normal user, not root. It asks for sudo when needed." >&2
  exit 1
fi
USER="$(id -un)"
export USER

case "$(uname -s)/$(uname -m)" in
  Linux/x86_64) system=x86_64-linux ;;
  Linux/aarch64) system=aarch64-linux ;;
  Darwin/arm64) system=aarch64-darwin ;;
  *) echo "Unsupported machine: $(uname -sm)" >&2; exit 1 ;;
esac

load_nix() {
  local profile=/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
  if ! command -v nix >/dev/null && [ -e "$profile" ]; then
    set +u
    # shellcheck disable=SC1090
    . "$profile"
    set -u
  fi
}

load_nix
if ! command -v nix >/dev/null; then
  echo "==> Installing Nix"
  installer="$(mktemp)"
  curl -fsSL https://channels.nixos.org/nix-latest/nix-installer -o "$installer"
  sh "$installer" install --enable-flakes
  rm -f "$installer"
  load_nix
fi
command -v nix >/dev/null || { echo "Nix is installed but not loaded. Open a new terminal and run this again." >&2; exit 1; }

export NIX_CONFIG="${NIX_CONFIG:-}
extra-experimental-features = nix-command flakes"

echo "==> Applying the configuration for $system (the first run downloads several GB)"
# "path:" also picks up files you have not added to git yet.
nix run "path:$repo#home-manager" -- switch --impure -b backup --flake "path:$repo#$system"

mise_config="$HOME/.config/mise/config.toml"
if [ -e "$mise_config" ] && [ ! "$mise_config" -ef "$repo/mise/config.toml" ]; then
  echo "==> Keeping your existing $mise_config"
else
  mkdir -p "$(dirname "$mise_config")"
  ln -sfn "$repo/mise/config.toml" "$mise_config"
fi

echo "==> Installing the default node, python, terraform, kubectl and helm"
for bin in "$HOME/.nix-profile/bin" "$HOME/.local/state/nix/profile/bin"; do
  [ -x "$bin/mise" ] && PATH="$bin:$PATH"
done
(cd "$HOME" && mise install)

echo "==> Done. Open a new terminal, then see \"After installing\" in README.md."
