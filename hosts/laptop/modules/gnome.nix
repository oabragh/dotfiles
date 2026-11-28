{ pkgs, lib, ... }:

# how much bloat do you want?
# Yes.
let
  gnomeCore = with pkgs; [
    decibels
    gnome-calendar
    gnome-calculator
    gnome-contacts
    gnome-secrets
    gnome-text-editor
    gnome-weather
    loupe
    nautilus
    papers
  ];

  gnomeExtra = with pkgs; [
    blanket # Background noises
    celluloid # Video player
    dialect # Translation
    iotas # Note taking
    hieroglyphic # Find latex/typst symbols by drawing it
    ghostty
    gradia # Screenshot editor
    rnote
    stamp # Email client
    wike # Wikipedia browser

    amberol # Music player
  ];

  gnomeExtensions = with pkgs.gnomeExtensions; [
    blur-my-shell
    alphabetical-app-grid
    gsconnect
    removable-drive-menu
    appindicator
    # TODO: input method panel missing
  ];

  icon-theme = pkgs.runCommand "papirus-apps-only" { } ''
    theme=$out/share/icons/Papirus-Apps-Only

    mkdir -p $theme
    cp -r ${pkgs.papirus-icon-theme}/share/icons/Papirus/. $theme/
    chmod -R u+w $theme
    rm -f $theme/icon-theme.cache
    find $theme -mindepth 2 -maxdepth 2 -type d ! -name apps -exec rm -rf {} +

    substituteInPlace $theme/index.theme \
      --replace-fail "Name=Papirus" "Name=Papirus-Apps-Only" \
      --replace-fail "Inherits=breeze,hicolor" "Inherits=Adwaita,hicolor"
  '';

  cursor = {
    cursor-theme = "Bibata-Modern-Classic";
    cursor-size = lib.gvariant.mkInt32 24;
  };
in

{
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;

  services.gnome.core-apps.enable = false;

  environment = {
    gnome.excludePackages = with pkgs; [
      gnome-tour
      gnome-user-docs
    ];

    systemPackages = builtins.concatLists [
      [
        pkgs.bibata-cursors
        icon-theme
      ]
      gnomeCore
      gnomeExtra
      gnomeExtensions
    ];
  };

  programs.kdeconnect = {
    enable = true;
    package = pkgs.gnomeExtensions.gsconnect;
  };

  programs.dconf.profiles = {
    gdm.databases = [
      { settings."org/gnome/desktop/interface" = cursor; }
    ];
    user.databases = [
      {
        settings."org/gnome/desktop/interface" = cursor // {
          icon-theme = "Papirus-Apps-Only";
        };
      }
    ];
  };
}
