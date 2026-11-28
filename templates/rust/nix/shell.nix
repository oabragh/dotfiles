{ pkgs, toolchain, ... }:

pkgs.mkShell {
  name = "{NAME}-dev-environment";

  packages = [
    toolchain
    pkgs.mold
  ];
}
