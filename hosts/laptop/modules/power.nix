{
  services.thermald.enable = true;

  services.logind.settings = {
    Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "ignore";
    };
  };

  powerManagement.powertop.enable = true;
}
