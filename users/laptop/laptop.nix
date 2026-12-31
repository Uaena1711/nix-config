# Linux laptop.
{ ... }:
{
  imports = [ ../common.nix ];

  # Makes Nix apps, fonts and graphics drivers work on Ubuntu, Fedora, etc.
  targets.genericLinux.enable = true;
}
