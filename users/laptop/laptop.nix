{ pkgs, repoDir, ... }:
{
  imports = [
    ../../modules/home-manager

    ../../modules/packages/core.nix
    ../../modules/packages/devops.nix
    ../../modules/packages/dev.nix
    ../../modules/packages/extras.nix # large; comment out for a lighter install
  ];

  within.alacritty.enable = true;
  within.git.enable = true;
  within.herdr.enable = true;
  within.mise.enable = true;
  within.neovim.enable = true;
  within.tmux.enable = true;
  within.zsh.enable = true;

  assertions = [{
    assertion = repoDir != "";
    message = "NIX_CONFIG_DIR is not set. Use ./install.sh or `make home`.";
  }];

  # Taken from whoever runs install.sh, so nothing personal is stored here.
  # This is why the build needs --impure.
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";

  # Leave this at the release you first installed with, even after upgrading.
  home.stateVersion = "26.11";

  home.sessionPath = [ "$HOME/.local/bin" ];
  programs.home-manager.enable = true;
  fonts.fontconfig.enable = true;

  # Makes Nix apps, fonts and graphics drivers work on Ubuntu, Fedora, etc.
  targets.genericLinux.enable = pkgs.stdenv.hostPlatform.isLinux;
}
