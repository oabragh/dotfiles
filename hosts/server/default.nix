{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./modules
    ../../modules
  ];

  services.qemuGuest.enable = true;

  boot.loader.timeout = 10;
  security.apparmor.enable = true;

  environment.systemPackages = with pkgs; [
    git
    neovim
  ];

  networking = {
    hostName = "server";
    domain = "oabragh.com";

    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  system.stateVersion = "26.05";
}
