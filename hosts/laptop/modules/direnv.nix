{
  programs.direnv = {
    enable = true;
    silent = true;

    settings = {
      whitelist.prefix = [
        "/srv/shared/projects/" # where things happen
      ];
    };
  };
}
