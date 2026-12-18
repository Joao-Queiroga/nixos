# Aspect for common for hosts config
{ den, ... }: {
  den.aspects.common = {
    includes = [
      den.batteries.hostname
      den.aspects.display
      den.aspects.boot
      den.aspects.bluetooth
      den.aspects.networking
      den.aspects.locale
      den.aspects.zsh
      den.aspects.nix-settings
      den.aspects.neovim
    ];

    nixos = { pkgs, lib, ... }: {
      environment.systemPackages = with pkgs; [
        vim
        wget
        btop
        file
        kitty
        unzip
        gparted
        exfatprogs
        killall
        python3
      ];
      fonts.packages = with pkgs; [ corefonts ];

      environment.binsh = lib.getExe pkgs.dash;

      programs = {
        nix-ld.enable = true;
        appimage = {
          enable = true;
          binfmt = true;
          package = pkgs.appimage-run.override {
            extraPkgs =
              p:
              with p;
              builtins.concatMap
                (x: [
                  x
                  (lib.getDev x)
                ])
                [
                  sdl3
                  opus
                  libvpx
                  dav1d
                  zstd
                  vulkan-headers
                  vulkan-loader
                ]
              ++ [
                clang
                lld
                gcc
                binutils
                pkg-config
                libgpg-error
                libgcrypt
              ];
          };
        };
        fuse.userAllowOther = true;
        chromium.enable = true;
        kdeconnect.enable = true;
        thunar.enable = true;
        java.enable = true;
      };
      services = {
        flatpak.enable = true;
        udisks2.enable = true;
        gvfs.enable = true;
        geoclue2.enable = true;
      };
      xdg.portal.enable = true;

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          mesa
          vulkan-tools
        ];
      };

    };
  };
}
