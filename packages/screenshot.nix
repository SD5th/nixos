{ pkgs, ... }:

let
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = with pkgs; [ coreutils grim slurp wl-clipboard libnotify ];
    text = ''
      dir="$HOME/Pictures/Screenshots"
      mkdir -p "$dir"
      file="$dir/$(date +%F_%H-%M-%S).png"

      case "$1" in
        region) grim -g "$(slurp)" "$file" ;;
        screen) grim "$file" ;;
      esac

      wl-copy < "$file"
      notify-send "Скриншот сохранён" "$file"
    '';
  };

  # Повторный вызов останавливает текущую запись.
  screenrec = pkgs.writeShellApplication {
    name = "screenrec";
    runtimeInputs = with pkgs; [ coreutils procps slurp wf-recorder libnotify ];
    text = ''
      if pkill -INT -x wf-recorder; then
        exit 0
      fi

      dir="$HOME/Videos/Recordings"
      mkdir -p "$dir"
      file="$dir/$(date +%F_%H-%M-%S).mp4"

      case "$1" in
        region) wf-recorder -g "$(slurp)" -f "$file" ;;
        screen) wf-recorder -f "$file" ;;
      esac

      notify-send "Запись сохранена" "$file"
    '';
  };
in
{
  home.packages = [ screenshot screenrec ];

  wayland.windowManager.sway.config.keybindings = {
    "Print" = "exec screenshot region";
    "Ctrl+Print" = "exec screenshot screen";
    "Shift+Print" = "exec screenrec region";
    "Ctrl+Shift+Print" = "exec screenrec screen";
  };
}
