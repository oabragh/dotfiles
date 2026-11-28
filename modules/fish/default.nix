{ pkgs, ... }:
{
  imports = [
    ./starship
  ];

  programs.fish = {
    enable = true;
    useBabelfish = true;

    interactiveShellInit = ''
      set -g fish_greeting

      fish_vi_key_bindings

      abbr -a nsh --set-cursor 'nix shell nixpkgs#%'
      abbr -a gcm --set-cursor 'git commit -m "%"'
    '';

    shellAliases = {
      ls = "eza --group-directories-first --icons=auto";
      ll = "eza -l --git --group-directories-first --icons=auto";
      la = "eza -la --git --group-directories-first --icons=auto";
      tree = "eza --tree --icons=auto";
    };
  };

  environment.systemPackages = with pkgs.fishPlugins; [
    fzf-fish
    autopair
    done
    sponge
    puffer
  ];

  users.defaultUserShell = pkgs.fish;
}
