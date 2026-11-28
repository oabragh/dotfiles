{ config, ... }:
let
  ports = config.modules.server.ports;
  domain = config.networking.domain;
  socialDomain = "social.${domain}";
  socialServerPort = ports.socialServer;
in
{
  services.gotosocial = {
    enable = true;
    setupPostgresqlDB = true;

    settings = {
      application-name = "Fediverse";
      host = socialDomain;
      port = socialServerPort;
      account-domain = domain;
    };
  };

  services.nginx.virtualHosts = {
    "${socialDomain}" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://127.0.0.1:${toString socialServerPort}";
        proxyWebsockets = true;
      };
    };
  };
}
