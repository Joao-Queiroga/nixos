{
  den.aspects.vpn = {
    nixos = {
      services.tailscale = {
        enable = true;
        useRoutingFeatures = "both";
      };
    };
    provides.to-users.homeManager = { pkgs, lib, ... }: {
      systemd.user.services.tailscale-systray = {
        Unit = {
          Description = "Tailscale systray";
          PartOf = [ "graphical-session.target" ];
          After = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = "${lib.getExe pkgs.tailscale} systray";
          Restart = "on-failure";
        };
        Install = {
          WantedBy = [ "graphical-session.target" ];
        };
      };
    };
  };
}
