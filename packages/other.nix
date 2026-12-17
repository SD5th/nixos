{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    glow
    wget
    curl
    htop
    sshfs
    firefox
    telegram-desktop
    spotify
    kdePackages.ktorrent
    kdePackages.kwalletmanager
    vscode
    reaper
    chezmoi
  ];
}
