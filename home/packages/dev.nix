# Languages, linters and coding agents.
# node and python are in ../../mise/config.toml because their versions change per project.
{ pkgs, ... }:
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

    # Java, build tools, database client
    cmake
    gnumake
    jdk17
    postgresql # psql

    # Docs and shell checks
    lychee
    shellcheck

    # Coding agents
    claude-code
    opencode
    repomix
  ];
}
