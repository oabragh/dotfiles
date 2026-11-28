{ pkgs, ... }:
{
  time.timeZone = "Africa/Casablanca";

  age.identityPaths = [
    "/etc/ssh/ssh_host_ed25519_key"
  ];

  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
    editor = false;
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernel.sysctl."kernel.sysrq" = 1;

  environment.systemPackages = with pkgs; [
    btop
    dust
    eza
    fd
    fzf
    jq
    pfetch
    ripgrep
    sd
    socat
    wget
  ];

  programs.zoxide = {
    enable = true;
    flags = [ "--cmd cd" ];
  };
}
