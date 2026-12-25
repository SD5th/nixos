let
  happ-nix = builtins.getFlake "github:d4hl/happ-nix/release";
in
{
  home.packages = [
    happ-nix.packages.x86_64-linux.happ
  ];
}
