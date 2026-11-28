{ toolchain, ... }:

{
  projectRootFile = "flake.nix";
  programs = {
    nixfmt.enable = true;

    rustfmt.enable = true;
    rustfmt.package = toolchain;

    taplo.enable = true;
  };
}
