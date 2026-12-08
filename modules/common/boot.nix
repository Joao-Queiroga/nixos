{ den, ... }: {
  den.aspects.boot.nixos = {
    boot = {
      loader = {
        # systemd-boot is the boot manager for all hosts. On hosts that enable
        # `chaotic.cachyos-eac`, the CachyOS-signed systemd-boot replaces the
        # stock one via `systemd.package` (set by that module).
        systemd-boot.enable = true;
        efi = {
          canTouchEfiVariables = true;
          efiSysMountPoint = "/boot/efi";
        };
        timeout = 0;
      };
      consoleLogLevel = 3;
      kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "udev.log_priority=3"
        "rd.systemd.show_status=auto"
        "kbd.numlock=1"
      ];
    };
  };
}
