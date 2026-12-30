{ ... }:
{
  programs.git = {
    enable = true;
    # Your name and email live in this file, outside the repo. See the README.
    includes = [{ path = "~/.gitconfig.local"; }];
    settings = {
      credential."https://github.com".helper = "!gh auth git-credential";
      credential."https://gist.github.com".helper = "!gh auth git-credential";
      credential."https://gitlab.com".helper = "!glab auth git-credential";
    };
  };
}
