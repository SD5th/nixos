{ ... }:

{
  programs.plasma.configFile = {
    kwinrc = {
      MouseBindings = {
        CommandActiveTitlebar2 = "Close";
        CommandInactiveTitlebar2 = "Close";
      };
      Windows.ElectricBorderDelay = 125;
      Xwayland.Scale = 1.25;
      Plugins.windowapertureEnabled = false;
    };

    kdeglobals = {
      General = {
        AccentColor = "104,107,111";
        LastUsedCustomAccentColor = "104,107,111";
        UseSystemBell = true;
        font = "Noto Sans,10,-1,5,50,0,0,0,0,0";
      };
      "KFileDialog Settings"."Show hidden files" = true;
    };

    auroraerc."kwin4_decoration_qml_plastik" = {
      titleAlignCenter = true;
      titleAlignLeft = false;
    };

    dolphinrc.MainWindow.MenuBar = "Disabled";

    kwalletrc.Wallet = {
      Enabled = true;
      "Launch Manager" = true;
    };
  };
}