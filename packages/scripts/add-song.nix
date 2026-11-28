# Install song (as .opus) from a youtube link to ~/Music, supports playlists

{ pkgs, lib, ... }:

(pkgs.writeShellScriptBin "add-song" /* bash */ ''
  exec ${lib.getExe pkgs.yt-dlp} \
    -x \
    -f "bestaudio/best" \
    --audio-format opus \
    --audio-quality 0 \
    --embed-metadata \
    --embed-thumbnail \
    --convert-thumbnails jpg \
    --parse-metadata "title:%(artist)s - %(title)s" \
    -o "$HOME/Music/%(artist,uploader)s/%(title)s.%(ext)s" \
    "$@"
'')
