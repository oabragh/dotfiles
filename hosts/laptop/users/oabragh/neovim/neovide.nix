{ pkgs, ... }:
let
  neovideConfig = {
    title-hidden = true;
    # frame = "none";
    tabs = false;
    srgb = true;

    font = {
      normal = "JetBrainsMono NF";
      size = 14;
      features = {
        "JetBrainsMono NF" = [
          "+ss01"
          "+ss07"
          "+ss11"
          "+calt"
          "+ss09"
          "+ss02"
          "+ss14"
        ];
      };
    };
  };
in
{
  users.users.oabragh.packages = [
    pkgs.neovide
  ];

  environment.sessionVariables = {
    EDITOR = "${pkgs.neovide}/bin/neovide";
  };

  hjem.users.oabragh.files = {
    ".config/neovide/config.toml" = {
      generator = (pkgs.formats.toml { }).generate "config.toml";
      value = neovideConfig;
    };
  };
}
