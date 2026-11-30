{ pkgs, ... }:
{
  networking.networkmanager = {
    enable = true;

    wifi.backend = "iwd";
    wifi.macAddress = "random";
    ethernet.macAddress = "random";

    settings.connection = {
      "ipv4.dhcp-send-hostname" = false;
      "ipv6.dhcp-send-hostname" = false;
    };
  };

  # TODO: just use resolved
  networking.networkmanager.dns = "none";
  networking.nameservers = [ "127.0.0.1" ];
  services.stubby =
    let
      inherit (pkgs.stubby.passthru) settingsExample;

      upstreams = [
        "1.1.1.3"
        "1.0.0.3"
      ];
    in
    {
      enable = true;
      settings = settingsExample // {
        upstream_recursive_servers = map (address: {
          address_data = address;
          tls_auth_name = "family.cloudflare-dns.com";
        }) upstreams;
      };
    };

  hardware.bluetooth = {
    powerOnBoot = false;
    settings.General.Experimental = true;
  };
}
