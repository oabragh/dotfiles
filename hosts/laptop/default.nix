{
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./modules
    ./users
    ../../modules
  ];

  networking.hostName = "laptop";

  boot.loader.timeout = 0;

  services.fwupd.enable = true;
  services.fstrim.enable = true;
  programs.fuse.userAllowOther = true;

  # lsmod | grep hp_wmi
  # boot.kernelModules = [ "hp-wmi" ];
  boot.initrd.kernelModules = [ "i915" ];

  environment.systemPackages = with pkgs; [
    brave
    keepassxc
  ];

  services.gnome.gcr-ssh-agent.enable = false;

  users.groups.shared = { };

  systemd.tmpfiles.rules = [
    # Shared folder for both users
    "d /srv/shared 2775 root shared -"
    "A+ /srv/shared - - - - d:group:shared:rwx,group:shared:rwX"
  ];

  system.stateVersion = "26.05";
}
