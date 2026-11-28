{ pkgs, ... }:
{
  imports = [
    ./git
    ./neovim
    ./packages.nix
    ./ssh-client.nix
  ];

  users.users.oabragh = {
    isNormalUser = true;
    description = "Omar Abragh";

    extraGroups = [
      "networkmanager"
      "video"
      "audio"
      "shared"

      # Sudon't
      "wheel"
    ];
  };
}
