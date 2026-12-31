{
  description = "One-command dev machine setup (Linux + macOS)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      forAll = nixpkgs.lib.genAttrs systems;
    in
    {
      # One configuration per platform; install.sh picks the right one.
      homeConfigurations = forAll (system:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true; # claude-code
          };
          extraSpecialArgs = {
            # Where this repo is checked out. install.sh sets it, so dotfiles can be
            # linked to the working copy instead of a read-only copy in the Nix store.
            repoDir = builtins.getEnv "NIX_CONFIG_DIR";
          };
          modules = [
            (if nixpkgs.lib.hasSuffix "darwin" system
             then ./users/mac/mac.nix
             else ./users/laptop/laptop.nix)
          ];
        });

      # The home-manager CLI, pinned by flake.lock.
      packages = forAll (system: {
        home-manager = home-manager.packages.${system}.home-manager;
      });
    };
}
