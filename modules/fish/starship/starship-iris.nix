{
  format = ''
    $hostname$username$directory$git_branch$nix_shell
    $character '';

  add_newline = true;

  hostname = {
    ssh_only = true;
    format = "[](fg:248)[󰒍 $hostname](bg:248 fg:239)[](fg:248) ";
    trim_at = ".";
    disabled = false;
  };

  username = {
    format = "[](fg:252)[ $user](bg:252 fg:253)[](fg:252) ";
    show_always = true;
  };

  directory = {
    format = "[](fg:255)[󰉋 $path$read_only](bg:255 fg:232)[](fg:255) ";
    read_only = " ";
    truncation_length = 1;
  };

  git_branch = {
    format = "[](fg:245)[󰊢 $branch](bg:245 fg:244)[](fg:245) ";
    truncation_length = 24;
    truncation_symbol = "…";
  };

  nix_shell = {
    format = "[](fg:245)[ $state(\\($name\\))](bg:245 fg:blue)[](fg:245) ";
  };

  character = {
    format = "$symbol";
    success_symbol = "[](bold fg:255)";
    error_symbol = "[](bold fg:249)";
    vimcmd_symbol = "[](bold fg:245)";
    vimcmd_visual_symbol = "[](bold fg:245)";
    vimcmd_replace_symbol = "[](bold fg:245)";
    vimcmd_replace_one_symbol = "[](bold fg:245)";
  };
}
