{ ... }:

{
  programs.plasma = {
    powerdevil.AC = {
      dimDisplay.enable = false;
      powerProfile = "performance";
      powerButtonAction = "turnOffScreen";
      whenLaptopLidClosed = "turnOffScreen";
      autoSuspend.action = "nothing";
    };

    kscreenlocker.timeout = 10;
  };
}