# Languages, linters and coding agents.
# node and python are in mise/config.toml because their versions change per project.
{ lib, pkgs, ... }:
{
  home.packages = with pkgs; [
    # Go
    delve
    go
    go-tools # staticcheck
    gofumpt
    golangci-lint
    gopls
    gotestsum
    gotools # goimports
    govulncheck
    mockgen
    sqlc

    # JavaScript
    bun
    pnpm
    wrangler
    yarn

    # Python
    poetry
    uv

    # Java, build tools
    cmake
    gnumake
    jdk17

    # Docs and shell checks
    lychee
    shellcheck

    # Coding agents
    claude-code
    repomix
  ]
  # On a Mac this would compile Node.js from source, so it's in users/mac/Brewfile.
  ++ lib.optional stdenv.hostPlatform.isLinux opencode;
}
