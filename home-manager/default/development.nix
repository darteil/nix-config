{ pkgs, ... }:
{
  home.packages = with pkgs; [
    pnpm
    nodejs-slim_26
    typescript
    vscode-langservers-extracted
    nixpkgs-fmt
    bash-language-server
    lua-language-server
    stylua
    nixd
    cargo
    rustc
    oxlint
    oxfmt
    miniserve
    # unstable.typescript-language-server
  ];
}
