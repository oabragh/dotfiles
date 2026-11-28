args@{
  self,
  config,
  pkgs,
  lib,
  keys,
  ...
}:

let
  inherit (import ./config.nix args) radicleConfig radicleService gitConfig;
in
{
  programs.git = {
    enable = true;
    config = gitConfig;
  };

  users.users.oabragh.packages = with pkgs; [
    git-cliff # CHANGELOG.md helper
    delta # Diff pager
    gitte # Git client
    forge-sparks # Notifications
    radicle-node
  ];

  age.secrets.radicle = {
    file = "${self}/secrets/laptop/radicle.age";
    owner = "oabragh";
    group = "users";
  };

  # TODO: bad approach...
  age.secrets.radicle-passphrase = {
    file = "${self}/secrets/laptop/radicle-passphrase.env.age";
    owner = "oabragh";
    group = "users";
  };

  hjem.users.oabragh = {
    files.".radicle/config.json" = {
      generator = lib.generators.toJSON { };
      value = radicleConfig;
    };

    files.".radicle/keys/radicle".source = config.age.secrets.radicle.path;
    files.".radicle/keys/radicle.pub".text = keys.radicle.laptop-node;
  };

  systemd.user.services.radicle-node = radicleService;
}
