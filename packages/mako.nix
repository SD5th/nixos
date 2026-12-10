{
  services.mako = {
    enable = true;
    settings = {
      font = "Noto Sans 10";
      background-color = "#1b1e20f2";
      text-color = "#fcfcfc";
      border-color = "#686b6f";
      border-size = 2;
      padding = "10";
      default-timeout = 7000;
      "urgency=high" = {
        border-color = "#da4453";
        default-timeout = 0;
      };
    };
  };
}
