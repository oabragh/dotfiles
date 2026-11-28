{ pkgs, lib, ... }:

let
  inherit (lib) getExe;
in

pkgs.mkShell {
  name = "{NAME}-dev-environment";

  packages = with pkgs; [
    python314
    uv
  ];

  # Managed with nix.
  env = {
    UV_PYTHON_DOWNLOADS = "never";
    UV_PYTHON = getExe pkgs.python314;
  };

  shellHook = ''
    ${getExe pkgs.uv} sync
  '';
}
