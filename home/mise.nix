# Installs mise and loads it in the shell. The versions are in ../mise/config.toml,
# which install.sh links into place: mise must be able to write to that file, and
# files managed by Nix are read-only.
{ ... }:
{
  programs.mise.enable = true;
}
