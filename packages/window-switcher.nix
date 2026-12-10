{ pkgs, ... }:

let
  # Список всех окон (включая свёрнутые в scratchpad) в fuzzel; выбор
  # фокусирует окно или возвращает его из scratchpad.
  window-switcher = pkgs.writeShellApplication {
    name = "window-switcher";
    runtimeInputs = with pkgs; [ sway jq fuzzel coreutils gnused ];
    text = ''
      entries=$(swaymsg -t get_tree | jq -r '
        def leaves:
          recurse(.nodes[]?, .floating_nodes[]?)
          | select((.type == "con" or .type == "floating_con") and .pid != null);
        ([.nodes[] | select(.name == "__i3") | leaves | .id]) as $hidden
        | leaves
        | .id as $id
        | (($hidden | index($id)) != null) as $is_hidden
        | [
            $id,
            $is_hidden,
            ((if $is_hidden then "[свёрнуто] " else "" end)
              + (.app_id // .window_properties.class // "?")
              + " — " + (.name // ""))
          ]
        | @tsv')

      [ -n "$entries" ] || exit 0

      index=$(printf '%s\n' "$entries" | fuzzel --dmenu --index --with-nth=3 --prompt="окно: ") || exit 0
      [ -n "$index" ] || exit 0

      line=$(printf '%s\n' "$entries" | sed -n "$((index + 1))p")
      id=$(printf '%s' "$line" | cut -f1)
      is_hidden=$(printf '%s' "$line" | cut -f2)

      if [ "$is_hidden" = "true" ]; then
        swaymsg "[con_id=$id] scratchpad show"
      else
        swaymsg "[con_id=$id] focus"
      fi
    '';
  };
in
{
  home.packages = [ window-switcher ];

  wayland.windowManager.sway.config.keybindings."Alt+Tab" = "exec window-switcher";
}
