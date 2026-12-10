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
    qbittorrent
    thunar
    seahorse
    vscode
    chezmoi
  ];
}
