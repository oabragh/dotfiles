{
  imports = [
    ./packages.nix
  ];

  users.users.student = {
    isNormalUser = true;
    description = "Studies";
    extraGroups = [
      "networkmanager"
      "video"
      "audio"
      "shared"
    ];

    # TODO: sudo upgrade opsec
    initialPassword = "student";
  };
}
