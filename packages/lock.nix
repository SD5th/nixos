{
  # PAM для swaylock подключает системный модуль sway (system/desktop.nix).
  programs.swaylock = {
    enable = true;
    settings = {
      color = "1b1e20";
      font = "Noto Sans";
      show-failed-attempts = true;
      indicator-radius = 90;
      inside-color = "1b1e20";
      ring-color = "686b6f";
      key-hl-color = "9fb4c7";
      layout-text-color = "fcfcfc";
      text-color = "fcfcfc";
    };
  };

  # Блокировка через 10 минут простоя (как kscreenlocker.timeout) и перед сном.
  # Система сама не засыпает.
  services.swayidle = {
    enable = true;
    timeouts = [
      { timeout = 600; command = "loginctl lock-session"; }
    ];
    events = {
      before-sleep = "loginctl lock-session";
      lock = "swaylock -f";
    };
  };

  wayland.windowManager.sway.config.keybindings."Mod4+l" = "exec loginctl lock-session";
}
