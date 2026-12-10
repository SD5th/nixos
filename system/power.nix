{
  # Закрытие крышки не усыпляет систему: экран гасит sway (см. packages/sway.nix).
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  services.upower.enable = true;
}
