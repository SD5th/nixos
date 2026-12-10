{ lib, ... }:

let
  names = builtins.attrNames (builtins.readDir ./packages);
  nixFiles = builtins.filter (name: lib.hasSuffix ".nix" name) names;
in
{
  imports = map (name: ./packages + "/${name}") nixFiles;
}
