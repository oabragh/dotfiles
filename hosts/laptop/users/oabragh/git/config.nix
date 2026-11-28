{
  config,
  pkgs,
  keys,
  ...
}:
rec {
  allowedSignersFile = pkgs.writeText "allowed-signers" ''
    contact@oabragh.com ${keys.radicle.laptop-node}
  '';

  gitConfig = {
    user = {
      name = "Omar Abragh";
      email = "contact@oabragh.com";
      signingkey = keys.radicle.laptop-node;
    };

    commit.gpgsign = true;
    tag.gpgsign = true;

    gpg.format = "ssh";
    gpg.ssh.allowedSignersFile = toString allowedSignersFile;

    init.defaultBranch = "main";
    push.autoSetupRemote = true;
    fetch.prune = true;
    branch.sort = "-committerdate";
    core.pager = "delta";

    url = {
      "git@github.com:".insteadOf = "gh:";
      "git@github.com:oabragh/".insteadOf = "my:";
      "git@codeberg.org:".insteadOf = "cb:";
    };
  };

  primarySeeds = [
    # Self hosted
    "z6MknUx5zFKTEEnWfaVwWHGE7GshBez84K3gKH6t2DHCCrmb@seed.oabragh.com:8776"

    # Community
    "z6MkrLMMsiPWUcNPHcRajuMi9mDfYckSoJyPwwnknocNYPm7@iris.radicle.network:58776"
    "z6Mkmqogy2qEM2ummccUthFEaaHvyYmYBYh3dbe9W4ebScxo@rosa.radicle.network:58776"
    "z6MkjDYUKMUeY58Vtr8dGJrHRvnTfjKWVGCBYJDVTHXsXzm5@seed.radicle.at:8776"
  ];

  radicleConfig = {
    publicExplorer = "https://radicle.network/nodes/$host/$rid$path";

    preferredSeeds = primarySeeds;

    cli = {
      hints = true;
    };

    node = {
      alias = "oabragh";
      network = "main";
      log = "INFO";
      relay = "auto";
      workers = 8;

      peers = {
        type = "dynamic";
      };

      connect = primarySeeds;

      seedingPolicy = {
        default = "block";
      };

      limits = {
        routingMaxSize = 1000;
        routingMaxAge = 604800;
        gossipMaxAge = 1209600;
        fetchConcurrency = 1;
        maxOpenFiles = 4096;
        fetchPackReceive = "500.0 MiB";
        fetchTimeout = 30;

        connection = {
          inbound = 128;
          outbound = 16;
        };

        rate = {
          inbound = {
            fillRate = 5.0;
            capacity = 1024;
          };
          outbound = {
            fillRate = 10.0;
            capacity = 2048;
          };
        };
      };
    };
  };

  radicleService = {
    wantedBy = [ "default.target" ];
    environment.RAD_HOME = "/home/oabragh/.radicle";

    serviceConfig = {
      ExecStart = "${pkgs.radicle-node}/bin/radicle-node";
      KillMode = "process";
      Restart = "always";
      RestartSec = 30;
      MemoryDenyWriteExecute = true;
      EnvironmentFile = config.age.secrets.radicle-passphrase.path;
    };
  };
}
