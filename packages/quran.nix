{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  wrapGAppsHook4,
  gtk4,
  libadwaita,
  glib,
  openssl,
  sqlite,
  gst_all_1,
}:

rustPlatform.buildRustPackage {
  pname = "quran";
  version = "0-unstable-2026-11-16";

  src = fetchFromGitHub {
    owner = "mikailbayram";
    repo = "quran";
    rev = "master";
    hash = "sha256-IcDwcxg59KGZA9DsJDDe0RKhCRk5jxmimDjVVCvFnTQ=";
  };

  cargoHash = "sha256-3wBhzpOVTugJenlz3NVy5CrUVmOzG117EMYN9ZnMccw=";

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook4
  ];

  buildInputs = [
    gtk4
    libadwaita
    glib
    openssl
    sqlite
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
  ];

  meta = with lib; {
    description = "Quran desktop reader and audio player built with GTK4 and libadwaita";
    homepage = "https://github.com/mikailbayram/quran";
    license = licenses.gpl3Plus;
    mainProgram = "quran";
    platforms = platforms.linux;
  };
}
