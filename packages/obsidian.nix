{ pkgs, ... }:

let
  # Electron без KDE выбирает `gio trash`, но gio нет в PATH обёртки.
  obsidian = pkgs.symlinkJoin {
    name = "obsidian";
    paths = [ pkgs.obsidian ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/obsidian --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.glib ]}
    '';
  };
in
{
  home.packages = [ obsidian ];
}
