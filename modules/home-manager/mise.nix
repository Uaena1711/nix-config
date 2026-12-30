{ config, lib, repoDir, ... }:
let
  cfg = config.within.mise;
  link = path: config.lib.file.mkOutOfStoreSymlink "${repoDir}/mise/${path}";
in
{
  options.within.mise.enable = lib.mkEnableOption "mise, for tools whose version changes per project";

  config = lib.mkIf cfg.enable {
    programs.mise.enable = true;
    # Linked to the working copy, so `mise use -g node@24` edits mise/config.toml here.
    xdg.configFile."mise/config.toml".source = link "config.toml";
  };
}
