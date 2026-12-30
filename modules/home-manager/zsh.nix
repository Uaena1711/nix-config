{ config, lib, pkgs, repoDir, ... }:
let
  cfg = config.within.zsh;
in
{
  options.within.zsh.enable = lib.mkEnableOption "zsh with my config";

  config = lib.mkIf cfg.enable {
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      history = {
        size = 50000;
        save = 50000;
        ignoreAllDups = true;
        share = true;
      };
      plugins = [
        { name = "fzf-tab"; src = "${pkgs.zsh-fzf-tab}/share/fzf-tab"; }
      ];
      initContent = ''
        # Prompt. `p10k configure` lets you choose your own; it saves ~/.p10k.zsh.
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
        if [[ -f ~/.p10k.zsh ]]; then
          source ~/.p10k.zsh
        else
          source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/config/p10k-lean.zsh
        fi

        source "${repoDir}/dotfiles/zsh/.config/zsh/main.zsh"
      '';
    };
    programs.fzf.enable = true;
    programs.zoxide.enable = true; # `z name` jumps to a folder you've visited
  };
}
