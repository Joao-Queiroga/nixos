{
  den.aspects.bluetooth = {
    nixos = {
      hardware.bluetooth.enable = true;
      services.blueman.enable = true;
    };
    provides.to-users = {
      homeManager.services.blueman-applet.enable = true;
    };
  };
}
