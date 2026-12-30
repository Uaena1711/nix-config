{ config, lib, pkgs, repoDir, ... }:
let
  cfg = config.within.alacritty;
  link = path: config.lib.file.mkOutOfStoreSymlink "${repoDir}/dotfiles/alacritty/.config/alacritty/${path}";
in
{
  options.within.alacritty.enable = lib.mkEnableOption "the Alacritty terminal";

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.alacritty ];
    xdg.configFile."alacritty/alacritty.toml".source = link "alacritty.toml";
  };
}
