let
  happ-nix = builtins.getFlake "github:d4hl/happ-nix/bd26eb6566b1270bbd25f6d41ec0c5786c20d93d";
in
{
  home.packages = [
    happ-nix.packages.x86_64-linux.happ
  ];
}
