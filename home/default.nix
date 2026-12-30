{ lib, pkgs, ... }:
{
  imports = [
    ./packages/core.nix
    ./packages/devops.nix
    ./packages/dev.nix
    ./packages/extras.nix # large; comment out for a lighter install
    ./shell.nix
    ./git.nix
    ./tmux.nix
    ./terminal.nix
    ./mise.nix
  ];

  # Taken from whoever runs install.sh, so nothing personal is stored here.
  # This is why the build needs --impure.
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";

  # Leave this at the release you first installed with, even after upgrading.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = true;

  # Makes Nix apps, fonts and completions visible on Ubuntu, Fedora, etc.
  targets.genericLinux.enable = pkgs.stdenv.hostPlatform.isLinux;
}
