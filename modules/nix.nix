{ pkgs, ... }:

{
  nix = {
    package = pkgs.lix;

    # i don't want my fans scream
    daemonCPUSchedPolicy = "idle";
    daemonIOSchedClass = "idle";

    settings = {
      auto-optimise-store = true;
      builders-use-substitutes = true;
      keep-going = true; # keep going ✊🏻

      experimental-features = [
        "flakes"
        "nix-command"
      ];

      trusted-users = [ "@wheel" ];
    };
  };

  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [ "radicle-node-1.10.3" ];
  };
}
