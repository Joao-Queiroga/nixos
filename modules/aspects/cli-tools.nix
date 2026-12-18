{
  den.aspects.cli-tools = {
    homeManager = { pkgs, ... }: {
      home.shellAliases = {
        cat = "bat";
        tree = "eza --tree";
        cd = "z";
        grep = "rg";
        du = "${pkgs.dust}/bin/dust";
      };

      home.packages = with pkgs; [
        dust
        fd
      ];

      programs = {
        zoxide.enable = true;
        bat.enable = true;
        ripgrep = {
          enable = true;
          arguments = [
            "--hidden"
            "--smart-case"
          ];
        };
        carapace.enable = true;
        fzf = {
          enable = true;
          historyWidget.command = "";
        };
        eza = {
          enable = true;
          icons = "auto";
        };
        nix-your-shell.enable = true;
        starship = {
          enable = true;
          enableTransience = true;
          enableInteractive = false;
          settings = {
            add_newline = false;
            character = {
              success_symbol = "[➜](bold green)";
              error_symbol = "[✗](bold red)";
              vicmd_symbol = "[](bold green)";
            };
          };
        };
        atuin = {
          enable = true;
          flags = [ "--disable-up-arrow" ];
          settings = {
            dialect = "uk";
            enter_accept = true;
            keymap_mode = "vim-normal";
            keymap_cursor = {
              emacs = "blink-block";
              vim_insert = "steady-bar";
              vim_normal = "steady-block";
            };
          };
        };
        tmux = {
          enable = true;
          escapeTime = 0;
          keyMode = "vi";
          extraConfig = ''
            set -gq allow-passthrough on
            bind -n M-H previous-window
            bind -n M-L next-window
            bind C-l send-keys 'C-l'
          '';
          plugins = with pkgs.tmuxPlugins; [
            yank
            vim-tmux-navigator
            sensible
            {
              plugin = tokyo-night-tmux;
              extraConfig = "set -g @tokyo-night-tmux_window_id_style none";
            }
          ];
        };
      };
    };
  };

}
