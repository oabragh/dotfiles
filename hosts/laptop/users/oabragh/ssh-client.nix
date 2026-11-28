{ keys, ... }:
let
  server = {
    aliases = [ "server" ];
    user = "root";
    ip = "159.195.112.189";
    pub = keys.hosts.server;
  };
in
{
  programs.ssh = {
    startAgent = true;

    knownHosts = {
      "server" = {
        publicKey = server.pub;
        hostNames = server.aliases;
      };

      # ...
    };

    extraConfig = ''
      Host ${builtins.concatStringsSep " " server.aliases}
        Hostname ${server.ip}
        User ${server.user}
        IdentityFile ~/.ssh/id_ed25519
        ServerAliveInterval 60
        ServerAliveCountMax 3

      Host *
        LogLevel QUIET
        AddKeysToAgent yes
        IdentitiesOnly yes
    '';
  };
}
