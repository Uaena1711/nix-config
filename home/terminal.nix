# Alacritty settings only. Install the app itself with your OS package manager:
# GPU apps from Nix often fail to start on non-NixOS Linux.
{ ... }:
{
  xdg.configFile."alacritty/alacritty.toml".text = ''
    [env]
    TERM = "xterm-256color"

    [window]
    padding.x = 10
    padding.y = 10
    opacity = 0.7
    blur = true
    option_as_alt = "Both"

    [font]
    normal.family = "MesloLGS Nerd Font Mono"
    size = 18
  '';
}
