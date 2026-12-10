{ lib, pkgs, ... }:

let
  mod = "Mod4";

  # Бесшумное изменение громкости/яркости; крупный шаг — обычные клавиши,
  # мелкий — с Alt (как раньше в KDE).
  volume = delta: "exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ ${delta}";
  brightness = delta: "exec brightnessctl set ${delta}";

  workspaces = map toString (lib.range 1 9);
in
{
  # Бинарник sway ставится системным модулем (system/desktop.nix).
  wayland.windowManager.sway = {
    enable = true;
    package = null;

    config = {
      modifier = mod;
      terminal = "foot";
      menu = "fuzzel";

      fonts = {
        names = [ "Noto Sans" ];
        size = 10.0;
      };

      bars = [ ];

      gaps.inner = 4;

      window = {
        titlebar = false;
        border = 2;
        commands = [
          { criteria.app_id = "pavucontrol"; command = "floating enable"; }
          { criteria.app_id = "wdisplays"; command = "floating enable"; }
          { criteria.app_id = ".blueman-manager-wrapped"; command = "floating enable"; }
        ];
      };

      colors = {
        focused = {
          border = "#686b6f";
          background = "#686b6f";
          text = "#ffffff";
          indicator = "#686b6f";
          childBorder = "#686b6f";
        };
        unfocused = {
          border = "#2a2e32";
          background = "#2a2e32";
          text = "#a0a4a8";
          indicator = "#2a2e32";
          childBorder = "#2a2e32";
        };
        focusedInactive = {
          border = "#2a2e32";
          background = "#2a2e32";
          text = "#a0a4a8";
          indicator = "#2a2e32";
          childBorder = "#2a2e32";
        };
        urgent = {
          border = "#da4453";
          background = "#da4453";
          text = "#ffffff";
          indicator = "#da4453";
          childBorder = "#da4453";
        };
      };

      input = {
        "type:keyboard" = {
          xkb_layout = "us,ru";
          xkb_options = "grp:alt_shift_toggle";
        };
        "type:touchpad" = {
          tap = "enabled";
          dwt = "enabled";
        };
      };

      output."*" = {
        scale = "1.25";
        bg = "#1b1e20 solid_color";
      };

      floating.modifier = mod;

      keybindings = {
        "${mod}+Return" = "exec foot";
        "Alt+space" = "exec fuzzel";
        "${mod}+Shift+q" = "kill";
        "${mod}+f" = "fullscreen toggle";
        "${mod}+Shift+f" = "floating toggle";
        "${mod}+n" = "move scratchpad";
        "${mod}+Shift+n" = "scratchpad show";
        "${mod}+p" = "exec wdisplays";
        "${mod}+Shift+r" = "reload";
        "${mod}+Shift+e" = "exec swaynag -t warning -m 'Выйти из sway?' -B 'Да' 'swaymsg exit'";

        "${mod}+Left" = "focus left";
        "${mod}+Down" = "focus down";
        "${mod}+Up" = "focus up";
        "${mod}+Right" = "focus right";
        "${mod}+Shift+Left" = "move left";
        "${mod}+Shift+Down" = "move down";
        "${mod}+Shift+Up" = "move up";
        "${mod}+Shift+Right" = "move right";

        "${mod}+h" = "splith";
        "${mod}+v" = "splitv";
        "${mod}+s" = "layout stacking";
        "${mod}+w" = "layout tabbed";
        "${mod}+e" = "layout toggle split";

        "${mod}+Tab" = "workspace back_and_forth";
        "${mod}+a" = "workspace next_on_output";
        "${mod}+Shift+a" = "workspace prev_on_output";

        "XF86AudioRaiseVolume" = volume "5%+";
        "XF86AudioLowerVolume" = volume "5%-";
        "Alt+XF86AudioRaiseVolume" = volume "1%+";
        "Alt+XF86AudioLowerVolume" = volume "1%-";
        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        "XF86AudioPlay" = "exec playerctl play-pause";
        "XF86AudioNext" = "exec playerctl next";
        "XF86AudioPrev" = "exec playerctl previous";

        "XF86MonBrightnessUp" = brightness "5%+";
        "XF86MonBrightnessDown" = brightness "5%-";
        "Alt+XF86MonBrightnessUp" = brightness "1%+";
        "Alt+XF86MonBrightnessDown" = brightness "1%-";
      }
      // lib.listToAttrs (lib.concatMap (n: [
        { name = "${mod}+${n}"; value = "workspace number ${n}"; }
        { name = "${mod}+Shift+${n}"; value = "move container to workspace number ${n}"; }
      ]) workspaces);
    };

    # Закрытая крышка гасит экран ноутбука (система при этом не засыпает).
    extraConfig = ''
      bindswitch --locked lid:on output eDP-1 power off
      bindswitch --locked lid:off output eDP-1 power on
    '';
  };

  home.packages = with pkgs; [
    wdisplays
    brightnessctl
    playerctl
    pavucontrol
  ];
}
