{ config, lib, pkgs, repoDir, ... }:
let
  cfg = config.within.herdr;
  link = path: config.lib.file.mkOutOfStoreSymlink "${repoDir}/dotfiles/herdr/.config/herdr/${path}";
in
{
  options.within.herdr.enable = lib.mkEnableOption "the herdr agent multiplexer";

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.herdr ];
    # Only these two are linked: herdr keeps its logs and sessions in the same folder.
    xdg.configFile."herdr/config.toml".source = link "config.toml";
    xdg.configFile."herdr/scripts".source = link "scripts";
  };
}
