{ inputs, ... }:
{
  imports = [
    (inputs.hjem.nixosModules.default)
    ./oabragh
    ./student
  ];

  # Override already existing files
  hjem.clobberByDefault = true;
}
