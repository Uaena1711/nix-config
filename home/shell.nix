{ pkgs, ... }:
{
  programs.fish = {
    enable = true;

    shellAliases = {
      g = "git";
      k = "kubectl";
      tf = "terraform";
      v = "nvim";
      vim = "nvim";
      ll = "eza -l -g --icons";
      lla = "eza -l -g --icons -a";
      # LocalStack accepts any credentials.
      awslocal = "AWS_ACCESS_KEY_ID=test AWS_SECRET_ACCESS_KEY=test AWS_DEFAULT_REGION=us-east-1 aws --endpoint-url=http://localhost:4566";
    };

    interactiveShellInit = ''
      set -g fish_greeting ""

      # Machine-specific or private settings; never committed.
      if test -f ~/.config/fish/local.fish
        source ~/.config/fish/local.fish
      end
    '';

    plugins = [
      { name = "tide"; src = pkgs.fishPlugins.tide.src; }
      { name = "z"; src = pkgs.fishPlugins.z.src; }
    ];
  };

  programs.fzf.enable = true;

  home.sessionVariables.EDITOR = "nvim";
  home.sessionPath = [ "$HOME/.local/bin" ];
}
