{ den, inputs, ... }: {
  den.aspects.gaming = {
    includes = [ den.aspects.zram ];

    nixos =
      {
        pkgs,
        lib,
        config,
        self',
        ...
      }:
      {
        imports = [
          (inputs.chaotic.nixosModules.default or { })
        ];
        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_xanmod;

        zramSwap.memoryPercent = 75;

        boot.kernelParams = [ "transparent_hugepage=madvise" ];
        boot.kernel.sysctl = {
          "vm.swappiness" = 180;
          "vm.watermark_boost_factor" = 0;
          "vm.watermark_scale_factor" = 125;
          "vm.page-cluster" = 0;
          "vm.min_free_kbytes" = 524288;
          "vm.dirty_ratio" = 10;
          "vm.dirty_background_ratio" = 5;
          "vm.compaction_proactiveness" = 20;
          "vm.lru_gen.enabled" = 7;
          "vm.lru_gen.min_ttl_ms" = 1000;
        };

        hardware.amdgpu = {
          initrd.enable = true;
          opencl.enable = true;
          overdrive.enable = true;
        };

        services.lact.enable = true;
        # LACT uses sudo to monitor GameMode on the user's D-Bus session.
        systemd.services.lactd.path = [ "/run/wrappers" ];

        programs = {
          steam = {
            enable = true;
            package = pkgs.steam;
            remotePlay.openFirewall = true;
            dedicatedServer.openFirewall = true;
            localNetworkGameTransfers.openFirewall = true;
          };
          gamescope = {
            enable = true;
            capSysNice = true;
          };
          gamemode = {
            enable = true;
            enableRenice = true;
            settings = {
              general.renice = 10;
              gpu = {
                apply_gpu_optimisations = "accept-responsibility";
                gpu_device = 1;
                amd_performance_level = "high";
              };
            };
          };
        };

        chaotic.cachyos-eac.enable = true;

        # Sign the freshly-installed kernels with our sbctl keys so they boot
        # under Secure Boot. The CachyOS EAC kernel is already signed by
        # CachyOS and must NOT be re-signed (EAC rejects a second signature),
        # so it is skipped here.
        boot.loader.systemd-boot.extraInstallCommands = ''
          for kernel in "${config.boot.loader.efi.efiSysMountPoint}"/EFI/nixos/*-bzImage.efi; do
            [ -e "$kernel" ] || continue
            case "$kernel" in
              *cachyos-eac*) continue ;;
            esac
            ${pkgs.sbctl}/bin/sbctl sign "$kernel" >/dev/null 2>&1 || true
          done
        '';

        specialisation.eac.configuration = {
          # Override the parent's `boot.kernelPackages` (xanmod, set via
          # mkDefault) so this specialisation uses the CachyOS EAC kernel.
          boot.kernelPackages = pkgs.linuxPackages_cachyos-eac-bin;
          # These desktop services pull in out-of-tree kernel modules
          # (v4l2loopback, ddcci-driver) that can't be built against the
          # prebuilt CachyOS EAC kernel, so disable them in this specialisation.
          programs.droidcam.enable = lib.mkForce false;
          services.ddccontrol.enable = lib.mkForce false;
        };

        environment.systemPackages = with pkgs; [
          sbctl
          lsfg-vk
          lsfg-vk-ui
          vkbasalt
          vkbasalt-cli
          heroic
          cemu
          prismlauncher
          mangohud
          goverlay
        ];
      };
  };
}
