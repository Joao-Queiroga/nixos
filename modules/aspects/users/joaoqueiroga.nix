{ den, ... }:
{
  den.aspects.joaoqueiroga = {
    includes = [
      den.batteries.primary-user
      den.batteries.host-aspects
      (den.batteries.user-shell "zsh")
      den.aspects.kitty
      den.aspects.zsh
      den.aspects.env-vars
      den.aspects.cli-tools
      den.aspects.yazi
      den.aspects.ai
    ];

    user = {
      extraGroups = [ "gamemode" ];
    };
    homeManager =
      {
        config,
        pkgs,
        ...
      }:
      {
        services = {
          network-manager-applet.enable = true;
          kdeconnect = {
            enable = true;
            indicator = true;
          };
        };

        home.pointerCursor.enable = true;
        gtk.enable = true;
        gtk.gtk2.configLocation = "${config.xdg.configHome}/gtk-2.0/gtkrc";
        qt.enable = true;

        programs = {
          helix = {
            enable = true;
            package = pkgs.evil-helix;
          };
          zathura = {
            enable = true;
            options = {
              adjust-open = "width";
              selection-clipboard = "clipboard";
              window-title-basename = true;
              recolor = true;
            };
          };
          imv.enable = true;
          mpv.enable = true;
          nh = {
            enable = true;
            flake = "${config.home.homeDirectory}/Projects/nixos";
          };
          devenv.enable = true;
          lazygit = {
            enable = true;
            settings = {
              gui.nerdFontsVersion = 3;
              os.editPreset = "nvim";
              promptToReturnFromSubprocess = false;
            };
          };
          btop = {
            enable = true;
            settings = {
              update_ms = 100;
              vim_keys = true;
              proc_tree = true;
              proc_gradient = false;
              proc_sorting = "pid";
              proc_mem_bytes = true;
              proc_filter_kernel = true;
              cpu_invert_lower = true;
              cpu_single_graph = true;
              mem_graphs = false;
            };
          };
          wiremix = {
            enable = true;
            settings = {
              keybindings = [
                {
                  key = {
                    Char = "L";
                  };
                  action = {
                    SetRelativeVolume = 0.1;
                  };
                }
                {
                  key = {
                    Char = "H";
                  };
                  action = {
                    SetRelativeVolume = -0.1;
                  };
                }
              ];
            };
          };
          home-manager.enable = true;
          chromium = {
            enable = true;
            package = pkgs.brave-origin;
          };
          bemenu.enable = true;
          rofi.enable = true;
        };

        home.packages = with pkgs; [
          nerd-fonts.jetbrains-mono
          pfetch
          ripdrag
          git
          p7zip
          filezilla
          telegram-desktop
          brightnessctl
          qbittorrent
          w3m
          nodejs
          rustc
          cargo
          cargo-generate
          clippy
          go
          gcc
          gnumake
          jq
        ];
      };
  };
}
