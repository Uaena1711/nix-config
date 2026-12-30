{ config, lib, pkgs, repoDir, ... }:
let
  cfg = config.within.tmux;
  conf = ../../dotfiles/tmux/.config/tmux;
  link = path: config.lib.file.mkOutOfStoreSymlink "${repoDir}/dotfiles/tmux/.config/tmux/${path}";
in
{
  options.within.tmux.enable = lib.mkEnableOption "tmux with my config";

  config = lib.mkIf cfg.enable {
    # Order matters: main.conf, catppuccin, status.conf, then cpu and weather.
    programs.tmux = {
      enable = true;
      plugins = with pkgs.tmuxPlugins; [
        { plugin = vim-tmux-navigator; extraConfig = builtins.readFile "${conf}/main.conf"; }
        resurrect # prefix + C-s saves, prefix + C-r restores
        catppuccin
        { plugin = cpu; extraConfig = builtins.readFile "${conf}/status.conf"; }
        weather
      ];
      extraConfig = "set -g status-style bg=default";
    };
    xdg.configFile."tmux/scripts".source = link "scripts";
  };
}
