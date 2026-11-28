# TODO: wrapper manager?
{ pkgs, ... }:
let
  neovimDeps = with pkgs; [
    tree-sitter
    unzip

    # rust
    rust-analyzer
    rustfmt

    # nix
    nixd
    nixfmt

    # lua
    lua-language-server
    stylua

    # python
    basedpyright
    ruff
    ty

    # typst
    tinymist
    typstyle

    # web
    css-variables-language-server
    vscode-langservers-extracted
    tailwindcss-language-server
    emmet-language-server

    # elixir
    elixir-ls

    # julia
    julia-bin

    # markdown
    marksman
    mdx-language-server
  ];

  nvim = (
    pkgs.symlinkJoin {
      name = "nvim";
      paths = [ pkgs.neovim ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/nvim \
          --suffix PATH : ${pkgs.lib.makeBinPath neovimDeps}
      '';
    }
  );
in
{
  imports = [
    ./neovide.nix
  ];

  users.users.oabragh.packages = [
    nvim
    pkgs.gcc
  ];
}
