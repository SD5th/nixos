{ ... }:

{
  programs.plasma.panels = [
    {
      location = "bottom";
      height = 46;
      opacity = "opaque";
      widgets = [
        "org.kde.plasma.kickoff"
        {
          iconTasks = {
            launchers = [ ];
            behavior.middleClickAction = "close";
          };
        }
        "org.kde.plasma.marginsseparator"
        {
          systemTray.items.extra = [
            "org.kde.plasma.notifications"
            "org.kde.plasma.devicenotifier"
            "org.kde.plasma.manage-inputmethod"
            "org.kde.plasma.mediacontroller"
            "org.kde.plasma.cameraindicator"
            "org.kde.plasma.clipboard"
            "org.kde.plasma.volume"
            "org.kde.plasma.brightness"
            "org.kde.plasma.battery"
            "org.kde.plasma.keyboardindicator"
            "org.kde.kscreen"
            "org.kde.plasma.networkmanagement"
            "org.kde.plasma.keyboardlayout"
            "org.kde.plasma.weather"
          ];
        }
        {
          digitalClock = {
            date.enable = true;
            date.format.custom = "dd-MMM-yyyy";
            time.format = "24h";
            calendar.firstDayOfWeek = "monday";
            settings.Appearance = {
              autoFontAndSize = false;
              fontFamily = "Noto Sans";
              fontWeight = 400;
            };
          };
        }
      ];
    }
  ];
}