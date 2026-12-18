{ inputs, ... }: {
  den.aspects.eac = {
    nixos =
      {
        config,
        pkgs,
        ...
      }:
      {
        imports = [ inputs.chaotic.nixosModules.default ];
        chaotic.cachyos-eac.enable = true;

        boot.loader.systemd-boot.extraInstallCommands = /* sh */ ''
          for kernel in "${config.boot.loader.efi.efiSysMountPoint}"/EFI/nixos/*-bzImage.efi; do
            [ -e "$kernel" ] || continue
            case "$kernel" in
              *cachyos-eac*) continue ;;
            esac
            ${pkgs.sbctl}/bin/sbctl sign "$kernel" >/dev/null 2>&1 || true
          done
        '';

        specialisation.eac.configuration = {
          boot.kernelPackages = pkgs.linuxPackages_cachyos-eac-bin;
        };
        environment.systemPackages = with pkgs; [
          sbctl
        ];
      };
  };
  flake-file.inputs = {
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    chaotic.inputs.nixpkgs.autoFollow = false;
  };
}
