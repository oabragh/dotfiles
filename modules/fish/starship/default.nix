{ pkgs, ... }:
let
  toToml = (pkgs.formats.toml { }).generate;

  iris = toToml "starship-iris.toml" (import ./starship-iris.nix);
  fallback = toToml "starship-fallback.toml" (import ./starship-fallback.nix);
in
{
  programs.starship.enable = true;

  programs.fish.shellInit = ''
    if test "$SUPPORTS_IRIS_PALETTE" = "1"
        set -gx SUPPORTS_IRIS_PALETTE (tty)
    end

    if test "$SUPPORTS_IRIS_PALETTE" = (tty)
        set -gx STARSHIP_CONFIG "${iris}"
    else
        set -gx STARSHIP_CONFIG "${fallback}"
    end
  '';
}
