{ lib, pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = false;
    fontDir.enable = true;
    fontconfig.defaultFonts = {
      serif = lib.mkForce [ "Noto Sans" ];
      sansSerif = lib.mkForce [ "Noto Sans" ];
      monospace = lib.mkForce [ "Noto Sans Mono" ];
      emoji = lib.mkForce [ ];
    };
    
    packages = lib.mkForce [ pkgs.noto-fonts-lgc-plus ];
  };
}
