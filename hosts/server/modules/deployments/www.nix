{ config, ... }:
let
  ports = config.modules.server.ports;
  domain = config.networking.domain;
  matrixServerPort = ports.matrixServer;
in
{
  services.nginx.virtualHosts = {
    "${domain}" = {
      enableACME = true;
      forceSSL = true;
      serverAliases = [ "www.${domain}" ];

      locations = {
        "= /.well-known/webfinger" = {
          return = "301 https://social.${domain}$request_uri";
        };

        "= /.well-known/nodeinfo" = {
          return = "301 https://social.${domain}$request_uri";
        };

        "= /.well-known/host-meta" = {
          return = "301 https://social.${domain}$request_uri";
        };

        "^~ /.well-known/matrix/" = {
          proxyPass = "http://127.0.0.1:${toString matrixServerPort}";
        };
      };
    };
  };
}
