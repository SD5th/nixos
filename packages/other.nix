{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    glow
    wget
    curl
    htop
    firefox
    telegram-desktop
    spotify
    kdePackages.ktorrent
    kdePackages.kwalletmanager
    kdePackages.dragon
    chezmoi
    pinta
    obsidian
  ];
}
