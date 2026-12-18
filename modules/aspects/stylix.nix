{
  den,
  inputs,
  self,
  ...
}:
{
  den.aspects.stylix =
    let
      common = pkgs: {
        enable = true;
        base16Scheme = self.theme;
        cursor = {
          name = "BreezeX-RosePine-Linux";
          package = pkgs.rose-pine-cursor;
          size = 27;
        };
        icons = {
          enable = true;
          dark = "Papirus-Dark";
          light = "Papirus-Light";
          package = pkgs.papirus-icon-theme;
        };
        fonts.monospace = {
          name = "JetBrainsMono Nerd Font";
          package = pkgs.nerd-fonts.jetbrains-mono;
        };
        polarity = "dark";
      };
    in
    {
      nixos =
        {
          lib,
          pkgs,
          ...
        }:
        {
          imports = [ inputs.stylix.nixosModules.stylix ];
          stylix = lib.recursiveUpdate (common pkgs) {
            targets.chromium.enable = false;
          };
        };

      # homeManager = { lib, pkgs, ... }: {
      #   imports = [ inputs.stylix.homeModules.stylix ];
      #   stylix = lib.recursiveUpdate (common pkgs) {
      #     targets.firefox.enable = false;
      #   };
      # };
    };
  den.default.includes = [ den.aspects.stylix ];

  flake-file.inputs = {
    stylix.url = "github:nix-community/stylix";
  };
}
