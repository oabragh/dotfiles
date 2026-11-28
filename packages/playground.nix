# ryoiki tenkai

{ pkgs, ... }:
let
  pythonEnv = (
    pkgs.python314.withPackages (
      py: with py; [
        numpy
        pandas
        scipy
        matplotlib
        requests
        rich
      ]
    )
  );
in
pkgs.writeShellApplication {
  name = "playground";
  runtimeInputs = with pkgs; [
    pythonEnv
    nasm
    gcc
  ];
  text = ''
    export STARSHIP_PLAYGROUND_PROMPT=1

    exec ${pkgs.lib.getExe pkgs.fish} "$@"
  '';
}
