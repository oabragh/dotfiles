args@{
  pkgs,
  self,
  ...
}:

{
  users.users.oabragh.packages = with pkgs; [
    foliate # EPUB reader
    newsflash # RSS client
    fractal # Matrix
    tuba # Fediverse
    halloy # IRC
    fragments # Torrent
    shortwave # Radio

    (pkgs.callPackage "${self}/packages/quran.nix" { })
    (import "${self}/packages/playground.nix" args)
  ] ++ (import "${self}/packages/scripts" args);
}
