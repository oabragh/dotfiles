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

  services.fwupd.enable = true;
  services.fstrim.enable = true;
  programs.fuse.userAllowOther = true;

  boot.loader.timeout = 0;
  boot.initrd.kernelModules = [ "i915" ];

  environment.systemPackages = with pkgs; [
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
