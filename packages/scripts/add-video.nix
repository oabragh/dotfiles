# Install youtube video to ~/Videos, supports playlists

{ pkgs, lib, ... }:

(pkgs.writeShellScriptBin "add-video" /* bash */ ''
  exec ${lib.getExe pkgs.yt-dlp} \
    -f "bestvideo[height<=1080]+bestaudio/best[height<=1080]" \
    --merge-output-format mp4 \
    --embed-metadata \
    --embed-thumbnail \
    --embed-subs \
    --sub-langs "en.*,ar.*" \
    -o "$HOME/Videos/%(uploader)s/%(title)s.%(ext)s" \
    "$@"
'')
