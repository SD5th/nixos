{ ... }:

{
  programs.plasma.kwin = {
    virtualDesktops.rows = 1;
    edgeBarrier = 50;
    cornerBarrier = false;
    effects = {
      windowOpenClose.animation = "glide";
      shakeCursor.enable = false;
    };
  };
}