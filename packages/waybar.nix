{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = {
      layer = "top";
      position = "bottom";
      height = 36;

      modules-left = [
        "sway/workspaces"
        "sway/mode"
        "sway/window"
      ];
      modules-right = [
        "tray"
        "pulseaudio"
        "backlight"
        "battery"
        "sway/language"
        "clock"
      ];

      "sway/workspaces".disable-scroll = true;

      "sway/window" = {
        max-length = 80;
        tooltip = false;
      };

      "sway/language" = {
        format = "{short}";
        tooltip = false;
      };

      tray.spacing = 10;

      pulseaudio = {
        format = "{icon} {volume}%";
        format-muted = "mute";
        format-icons.default = [ "vol" ];
        format-source = "";
        on-click = "pavucontrol";
        tooltip = false;
      };

      backlight = {
        format = "bri {percent}%";
        tooltip = false;
      };

      battery = {
        format = "{capacity}%";
        format-charging = "{capacity}% +";
        format-plugged = "{capacity}% ac";
        states = {
          warning = 25;
          critical = 10;
        };
      };

      clock = {
        format = "{:%d-%b-%Y  %H:%M}";
        tooltip-format = "<tt>{calendar}</tt>";
        calendar = {
          mode = "month";
          weeks-pos = "";
          "first-day-of-week" = 1;
        };
      };
    };

    style = ''
      * {
        font-family: "Noto Sans";
        font-size: 13px;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background: #1b1e20;
        color: #fcfcfc;
      }

      #workspaces button {
        padding: 0 10px;
        color: #a0a4a8;
        background: transparent;
      }

      #workspaces button.focused {
        color: #ffffff;
        background: #686b6f;
      }

      #workspaces button.urgent {
        background: #da4453;
      }

      #mode {
        padding: 0 10px;
        background: #da4453;
      }

      #window {
        padding: 0 10px;
      }

      #tray,
      #pulseaudio,
      #backlight,
      #battery,
      #language,
      #clock {
        padding: 0 10px;
      }

      #battery.warning {
        color: #f67400;
      }

      #battery.critical {
        color: #da4453;
      }
    '';
  };
}
