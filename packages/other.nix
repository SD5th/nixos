{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    wget
    curl
    htop
    sshfs
    firefox
    telegram-desktop
    spotify
    kdePackages.ktorrent
    kdePackages.kwalletmanager
    blueman
    vscode
    chezmoi
  ];
}
