# Everyday command-line tools.
{ lib, pkgs, ... }:
{
  home.packages = with pkgs; [
    aria2
    bat
    eza
    fd
    gh
    glab
    inetutils # telnet
    jq
    lazygit
    neovim
    nerd-fonts.meslo-lg
    nmap
    ripgrep
    stow
    tree-sitter
    unzip
    wget
    xxhash
    yq-go
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    wl-clipboard # clipboard on Wayland
    xclip # clipboard on X11
  ];
}
