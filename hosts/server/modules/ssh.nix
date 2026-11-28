{ keys, ... }:
{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PrintLastLog = false;
      ClientAliveInterval = 60;
      ClientAliveCountMax = 3;
    };
  };

  users.users.root.openssh.authorizedKeys.keys = keys.laptopOnly;
}
