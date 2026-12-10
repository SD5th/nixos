{ pkgs, ... }:

{
  # Апплеты вместо плазменных виджетов: показываются в трее waybar.
  services.network-manager-applet.enable = true;
  services.blueman-applet.enable = true;

  # Агент polkit (диалоги авторизации) вместо KDE-шного.
  services.polkit-gnome.enable = true;

  # История буфера обмена вместо плазменного виджета clipboard.
  services.cliphist.enable = true;

  home.packages = [ pkgs.wl-clipboard ];

  wayland.windowManager.sway.config.keybindings."Mod4+c" =
    "exec cliphist list | fuzzel --dmenu | cliphist decode | wl-copy";
}
