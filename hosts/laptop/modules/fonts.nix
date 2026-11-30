{ pkgs, ... }:

{
  console = {
    font = "ter-v24n";
    keyMap = "sv-latin1";
    packages = [ pkgs.terminus_font ];
  };

  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      source-serif
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

    fontconfig = {
      hinting.style = "medium";
      subpixel.rgba = "rgb";
      defaultFonts = {
        sansSerif = [
          "Noto Sans"
          "Noto Sans Arabic"
        ];
        serif = [
          "Source Serif 4"
          "Noto Naskh Arabic"
        ];
        monospace = [
          "JetBrainsMono Nerd Font"
        ];
        emoji = [
          "Noto Color Emoji"
        ];
      };
    };
  };

}
