{ lib, ... }: {
  den.aspects.zram.nixos = { lib, ... }: {
    zramSwap = lib.mkDefault {
      enable = true;
      algorithm = "zstd";
      priority = 100;
    };
    boot.kernel.sysctl = lib.mkDefault {
      "vm.swappiness" = 180;
      "vm.watermark_boost_factor" = 0;
      "vm.watermark_scale_factor" = 125;
      "vm.page-cluster" = 0;
    };
  };
}
