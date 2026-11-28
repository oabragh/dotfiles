{
  outputs =
    inputs:
    let
      inherit (inputs.nixpkgs) lib;

      subDirs =
        dir:
        builtins.attrNames (lib.filterAttrs (name: type: type == "directory") (builtins.readDir ./${dir}));

      system = "x86_64-linux";

      pkgs = import inputs.nixpkgs {
        inherit system;
      };
    in
    {
      nixosConfigurations =
        let
          mkHost =
            hostname:
            lib.nixosSystem {
              modules = [
                ./hosts/${hostname}
                (inputs.agenix.nixosModules.default)
              ];

              specialArgs = {
                inherit inputs;
                self = inputs.self;
                keys = import ./secrets/keys.nix;
              };
            };
        in
        lib.genAttrs (subDirs "hosts") mkHost;

      templates =
        let
          mkTemplate = name: {
            path = ./templates/${name};
            description = "${name} template";
          };
        in
        lib.genAttrs (subDirs "templates") mkTemplate;

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.nixfmt-tree
          (inputs.agenix.packages.${system}.default)
        ];
      };
    };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
