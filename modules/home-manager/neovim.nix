{ config, lib, pkgs, repoDir, ... }:
let
  cfg = config.within.neovim;
  link = path: config.lib.file.mkOutOfStoreSymlink "${repoDir}/dotfiles/nvim/.config/${path}";
in
{
  options.within.neovim.enable = lib.mkEnableOption "Neovim with my config";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      neovim
      # Needed by the plugins. Mason installs the other language servers.
      lua-language-server
      nil # Nix language server
      tree-sitter
      websocat
    ] ++ lib.optional stdenv.hostPlatform.isLinux gcc; # compiles treesitter parsers

    home.sessionVariables.EDITOR = "nvim";

    # Linked to the working copy, so edits are live and lazy.nvim can update its lockfile.
    xdg.configFile."nvim".source = link "nvim";
  };
}
