{ den, ... }: {
  den.aspects.desktop = {
    includes = [
      den.aspects.common
      den.aspects.periferics
    ];

    nixos =
      {
        pkgs,
        ...
      }:
      {
        environment.systemPackages = with pkgs; [
          ddcutil
          discord
          obs-studio
        ];
        environment.sessionVariables = {
          ACO_COMPILER = "aco";
          QSG_RHI_BACKEND = "vulkan";
        };
        services.ddccontrol.enable = true;
        services.ddccontrol.package = pkgs.ddcutil-service;
        # The nixpkgs `programs.droidcam` module already installs v4l2loopback
        # (boot.extraModulePackages) and loads v4l2loopback + snd-aloop
        # (boot.kernelModules). We only add our custom module options here.
        programs.droidcam.enable = true;
        boot.extraModprobeConfig = ''
          options v4l2loopback exclusive_caps=1 card_label="DroidCam" video_nr=10
        '';
      };
  };
}
