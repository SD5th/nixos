{ lib, ... }:

let
  names = builtins.attrNames (builtins.readDir ./session);
  nixFiles = builtins.filter (name: lib.hasSuffix ".nix" name) names;
in
{
  imports = map (name: ./session + "/${name}") nixFiles;
}
