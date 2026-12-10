{ ... }:

{
  programs.plasma.shortcuts = {
    "KDE Keyboard Layout Switcher" = {
      "Switch to Last-Used Keyboard Layout" = [ ];
      "Switch to Next Keyboard Layout" = "Alt+Shift";
    };
    "kaccess" = {
      "Toggle Screen Reader On and Off" = [ ];
    };
    "kmix" = {
      "decrease_microphone_volume" = [ ];
      "decrease_volume_small" = "Alt+Volume Down";
      "increase_microphone_volume" = [ ];
      "increase_volume_small" = "Alt+Volume Up";
      "mic_mute" = "Microphone Mute";
    };
    "ksmserver" = {
      "Lock Session" = "Meta+L";
    };
    "kwin" = {
      "Activate Window Demanding Attention" = [ ];
      "Expose" = [ ];
      "ExposeAll" = [ ];
      "ExposeClass" = [ ];
      "Grid View" = [ ];
      "Kill Window" = [ ];
      "MoveMouseToCenter" = [ ];
      "MoveMouseToFocus" = [ ];
      "Overview" = "Meta+Tab";
      "Switch One Desktop Down" = [ ];
      "Switch One Desktop Up" = [ ];
      "Switch Window Down" = [ ];
      "Switch Window Left" = [ ];
      "Switch Window Right" = [ ];
      "Switch Window Up" = [ ];
      "Switch to Desktop 1" = [ ];
      "Switch to Desktop 2" = [ ];
      "Switch to Desktop 3" = [ ];
      "Switch to Desktop 4" = [ ];
      "Walk Through Windows" = "Alt+Tab";
      "Walk Through Windows (Reverse)" = "Alt+Shift+Tab";
      "Walk Through Windows of Current Application" = [ ];
      "Walk Through Windows of Current Application (Reverse)" = [ ];
      "Window Close" = "Meta+Shift+Q";
      "Window Fullscreen" = "Meta+F";
      "Window Maximize" = "Meta+M";
      "Window Minimize" = "Meta+N";
      "Window One Desktop Down" = [ ];
      "Window One Desktop Up" = [ ];
      "Window One Desktop to the Left" = [ ];
      "Window One Desktop to the Right" = [ ];
      "Window Operations Menu" = [ ];
      "Window to Next Screen" = [ ];
      "Window to Previous Screen" = [ ];
      "disableInputCapture" = [ ];
    };
    "org_kde_powerdevil" = {
      "Decrease Keyboard Brightness" = [ ];
      "Decrease Screen Brightness Small" = "Alt+Monitor Brightness Down";
    };
    "plasmashell" = {
      "next activity" = "Meta+A";
      "previous activity" = "Meta+Shift+A";
    };
    "services/org.kde.konsole.desktop" = {
      "_launch" = "Meta+Return";
    };
    "services/org.kde.krunner.desktop" = {
      "RunClipboard" = [ ];
      "_launch" = "Alt+Space";
    };
    "services/org.kde.kscreen.desktop" = {
      "ShowOSD" = "Meta+P";
    };
    "services/org.kde.plasma-systemmonitor.desktop" = {
      "_launch" = "Ctrl+Shift+Esc";
    };
    "services/org.kde.plasma.emojier.desktop" = {
      "_launch" = [ ];
    };
    "services/org.kde.spectacle.desktop" = {
      "ActiveWindowScreenShot" = [ ];
      "FullScreenScreenShot" = "Ctrl+Print";
      "RecordRegion" = "Shift+Print";
      "RecordScreen" = "Ctrl+Shift+Print";
      "RecordWindow" = [ ];
      "RectangularRegionScreenShot" = "Print";
      "WindowUnderCursorScreenShot" = [ ];
      "_launch" = [ ];
    };
    "services/org.kde.touchpadshortcuts.desktop" = {
      "DisableTouchpad" = [ ];
      "EnableTouchpad" = [ ];
      "ToggleTouchpad" = [ ];
    };
    "services/systemsettings.desktop" = {
      "_launch" = [ ];
    };
  };
}