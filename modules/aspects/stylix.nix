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

      homeManager =
        {
          lib,
          config,
          pkgs,
          osConfig,
          ...
        }:
        {
          imports = lib.optionals (osConfig == null) [ inputs.stylix.homeManagerModules.stylix ];
          stylix = lib.mkIf (osConfig == null) (common pkgs);
          xdg.configFile."kdeglobals".text =
            let
              c = config.lib.stylix.colors;
              scheme = lib.concatStrings (lib.filter lib.isString (builtins.split "[^a-zA-Z]" c.scheme));
              rgb =
                name: "${toString c."${name}-rgb-r"},${toString c."${name}-rgb-g"},${toString c."${name}-rgb-b"}";
              mkFont = name: size: "${name},${toString size},-1,5,50,0,0,0,0,0";
              sans = config.stylix.fonts.sansSerif;
              mono = config.stylix.fonts.monospace;
              sz = config.stylix.fonts.sizes;

              base = {
                BackgroundNormal = rgb "base00";
                BackgroundAlternate = rgb "base01";
                DecorationFocus = rgb "base0D";
                DecorationHover = rgb "base0D";
                ForegroundNormal = rgb "base05";
                ForegroundActive = rgb "base05";
                ForegroundInactive = rgb "base05";
                ForegroundLink = rgb "base05";
                ForegroundVisited = rgb "base05";
                ForegroundNegative = rgb "base08";
                ForegroundNeutral = rgb "base0D";
                ForegroundPositive = rgb "base0B";
              };
              set = name: extra: ''
                [${name}]
                ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "${k}=${v}") (base // extra))}
              '';
            in
            ''
              [General]
              ColorScheme=${scheme}
              font=${mkFont sans.name sz.applications}
              fixed=${mkFont mono.name sz.terminal}
              desktopFont=${mkFont sans.name sz.desktop}
              menuFont=${mkFont sans.name sz.desktop}
              toolBarFont=${mkFont sans.name sz.desktop}
              taskbarFont=${mkFont sans.name sz.desktop}
              smallestReadableFont=${mkFont sans.name sz.desktop}

              ${set "Colors:Window" { }}
              ${set "Colors:View" { }}
              ${set "Colors:Button" { }}
              ${set "Colors:Tooltip" { }}
              ${set "Colors:Complementary" { }}
              ${set "Colors:Selection" {
                BackgroundNormal = rgb "base0D";
                BackgroundAlternate = rgb "base0D";
                ForegroundNormal = rgb "base00";
                ForegroundActive = rgb "base00";
                ForegroundInactive = rgb "base00";
                ForegroundLink = rgb "base00";
                ForegroundVisited = rgb "base00";
              }}

              [WM]
              activeFont=${mkFont sans.name sz.desktop}
              activeBackground=${rgb "base00"}
              activeForeground=${rgb "base05"}
              inactiveBackground=${rgb "base00"}
              inactiveForeground=${rgb "base05"}

              [UiSettings]
              ColorScheme=${scheme}
            '';
        };
    };
  den.default.includes = [ den.aspects.stylix ];

  flake-file.inputs = {
    stylix.url = "github:nix-community/stylix";
  };
}
