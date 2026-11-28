{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bat
    dogedns
    hyperfine
    tealdeer
    (ouch.override { enableUnfree = true; })
  ];

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 7d --keep 5";
    flake = "/srv/shared/projects/dotfiles";
  };

  programs.nix-ld.enable = true;
  programs.gnupg.agent.enable = true;
}
