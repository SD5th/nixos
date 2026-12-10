{ pkgs, ... }:

{
  # Сам sway включается здесь (сессия, PAM для swaylock, polkit, портал),
  # а его настройки лежат в packages/sway.nix через home-manager.
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd sway";
      user = "greeter";
    };
  };

  # Хранилище секретов вместо kwallet. Разблокируется при входе через greetd.
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  security.polkit.enable = true;

  # Модуль sway уже включает wlr- и gtk-порталы; здесь только секреты.
  xdg.portal.config.sway."org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];

  # Для файлового менеджера: корзина, монтирование, сетевые ресурсы.
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Нужен home-manager для настроек GTK (тёмная схема).
  programs.dconf.enable = true;

  # Electron и прочие приложения — нативно в Wayland.
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
