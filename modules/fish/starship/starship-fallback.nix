# TODO: remake this
{
  format = ''
    $hostname$username$directory$git_branch$nix_shell
    $character '';

  add_newline = true;

  hostname = {
    ssh_only = true;
    format = "[󰒍 $hostname](fg:bright-red) ";
    trim_at = ".";
    disabled = false;
  };

  username = {
    format = "[@$user](fg:bright-green) ";
    show_always = true;
  };

  directory = {
    format = "in [󰉋 $path$read_only](fg:bright-yellow) ";
    read_only = " (readonly)";
    truncation_length = 1;
  };

  git_branch = {
    format = "[󰊢 $branch](fg:bright-cyan) ";
    truncation_length = 24;
    truncation_symbol = "…";
  };

  nix_shell = {
    format = "[$state(\\($name\\))](fg:bright-magenta) ";
  };

  character = {
    format = "$symbol";
    success_symbol = "[\\$](fg:green)";
    error_symbol = "[\\$](fg:red)";
  };
}
