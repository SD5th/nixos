{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Noto Sans:size=11";
        terminal = "foot";
        width = 40;
        lines = 10;
      };
      colors = {
        background = "1b1e20f2";
        text = "fcfcfcff";
        match = "9fb4c7ff";
        selection = "686b6fff";
        selection-text = "ffffffff";
        border = "686b6fff";
      };
      border = {
        width = 2;
        radius = 4;
      };
    };
  };
}
