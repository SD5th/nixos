{ lib, ... }:

let
  plasma-manager = builtins.getFlake "github:nix-community/plasma-manager/a19a2a029fa180911bd89c554dca1616e10f4c1d";
  names = builtins.attrNames (builtins.readDir ./plasma);
  nixFiles = builtins.filter (name: lib.hasSuffix ".nix" name) names;

  # plasma-manager пишет настройки в ~/.config.
  # Сам рабочий стол включается в system/desktop.nix.
in
{
  imports =
    [ plasma-manager.homeModules.plasma-manager ]
    ++ map (name: ./plasma + "/${name}") nixFiles;
}
