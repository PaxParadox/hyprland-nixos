# Home Manager configuration
{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "24.11";

  # Packages that should be installed to the user profile
  home.packages = with pkgs; [
    # Terminal and shell
    fish
    starship
    exa
    bat
    ripgrep
    fd
    
    # Development tools
    git
    neovim
    nodejs
    python3
    
    # Media and utilities
    mpv
    feh
    neofetch
    
    # Hyprland utilities
    hyprpaper
    hypridle
    hyprlock
    hyprcursor
    
    # Wayland utilities
    mako
    swaync
    wlogout
    wlsunset
    
    # Fonts
    (nerdfonts.override { fonts = [ "FiraCode" "JetBrainsMono" ]; })
  ];

  # Enable Fish shell
  programs.fish = {
    enable = true;
    shellInit = ''
      starship init fish | source
    '';
  };

  # Enable Starship prompt
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };

  # Git configuration
  programs.git = {
    enable = true;
    userName = "User";
    userEmail = "user@example.com";
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };

  # Neovim configuration
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    extraPackages = with pkgs; [
      ripgrep
      fd
      nodejs
    ];
  };

  # Alacritty terminal
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        size = 12.0;
        normal = {
          family = "FiraCode Nerd Font";
          style = "Regular";
        };
      };
      colors = {
        primary = {
          background = "0x1e1e2e";
          foreground = "0xcdd6f4";
        };
      };
    };
  };

  # Waybar configuration
  programs.waybar = {
    enable = true;
    settings = [
      {
        layer = "top";
        position = "top";
        height = 30;
        spacing = 4;
        modules-left = [ "sway/workspaces" "sway/mode" "sway/scratchpad" ];
        modules-center = [ "sway/window" ];
        modules-right = [ "pulseaudio" "network" "cpu" "memory" "temperature" "backlight" "battery" "battery#bat2" "tray" "clock" ];
        
        "sway/workspaces" = {
          disable-scroll = true;
          all-outputs = true;
        };
        
        "pulseaudio" = {
          scroll-step = 5;
        };
        
        "clock" = {
          format = "{:%Y-%m-%d %H:%M}";
        };
      }
    ];
  };

  # Wofi launcher
  programs.wofi = {
    enable = true;
    style = ''
      * {
        font-family: "FiraCode Nerd Font";
        font-size: 14px;
      }
      window {
        background-color: #1e1e2e;
        border: 2px solid #89b4fa;
      }
    '';
  };

  # Hyprpaper wallpaper
  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [ "~/.config/hypr/wallpaper.jpg" ];
      wallpaper = [ "eDP-1,~/.config/hypr/wallpaper.jpg" ];
    };
  };

  # Hypridle
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "hyprlock";
        before_sleep_cmd = "hyprlock";
      };
      
      listener = [
        {
          timeout = 300;
          on-timeout = "hyprlock";
        }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };

  # Hyprlock
  programs.hyprlock = {
    enable = true;
    settings = {
      background = {
        path = "screenshot";
        blur_size = 8;
        blur_passes = 2;
      };
      
      input-field = {
        size = "200, 50";
        font_family = "FiraCode Nerd Font";
        placeholder_text = "Password...";
      };
    };
  };

  # GTK theme (Garuda style)
  gtk = {
    enable = true;
    theme = {
      name = "Sweet-Dark";
      package = pkgs.sweet-theme;
    };
    iconTheme = {
      name = "Tela-circle-dark";
      package = pkgs.tela-icon-theme;
    };
    font = {
      name = "FiraCode Nerd Font";
      size = 12;
    };
  };

  # XDG user directories
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  # Session variables
  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    XDG_CURRENT_DESKTOP = "Hyprland";
  };

  # Hyprland config symlink
  home.file.".config/hypr".source = ../hypr;

}