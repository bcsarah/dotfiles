{ config, pkgs, ... }:

let
    homeDirectory = "${config.home.homeDirectory}";
    dotfiles      = "${homeDirectory}/dotfiles";
    createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;

    configs = [
        "mango"
        "niri"
        "foot"
        "waybar"
        "rofi"
        "dunst"
        "swaylock"

        "nvim"
        "tmux"
        "yazi"
        "fish"
        "fastfetch"
    ];

    hiddenDesktops = {
        btop = "btop";
        nvim = "Neovim";
        yazi = "Yazi File Manager";
        rofi = "Rofi";
        rofi-theme-selector = "Rofi Theme Selector";
        mpv = "mpv";
        foot-server = "Foot Server";
        footclient = "Foot Client";
        syncthing-ui = "Syncthing Web UI";
    };
in

{
    home.username = "bcsarah";
    home.homeDirectory = "/home/bcsarah";
    home.stateVersion = "26.11";

    # User Dirs
    xdg.userDirs = {
        enable = true;
        createDirectories = true;

        desktop     = null;
        documents   = "${homeDirectory}/docs";
        download    = "${homeDirectory}/downloads";
        music       = "${homeDirectory}/music";
        pictures    = "${homeDirectory}/images";
        videos      = "${homeDirectory}/videos";
        projects    = null;
        templates   = null;
        publicShare = null;
    };

    # Default Applicattions
    xdg.mimeApps = {
        enable = true;

        defaultApplications = {
            "text/html"              = "firefox.desktop";
            "x-scheme-handler/http"  = "firefox.desktop";
            "x-scheme-handler/https" = "firefox.desktop";
            "inode/directory"        = "yazi.desktop";
            "image/png"              = "imv.desktop";
            "image/jpeg"             = "imv.desktop";
            "image/webp"             = "imv.desktop";
            "image/gif"              = "imv.desktop";
            "video/*"                = "mpv.desktop";
            "audio/*"                = "mpv.desktop";
            "application/pdf"        = "firefox.desktop";
        };
    };

    # Config Files
    xdg.configFile = builtins.listToAttrs (
        builtins.map (name: {
            name = name;
            value.source = createSymlink "${dotfiles}/${name}";
        }) configs
    );

    # Hide .desktops
    xdg.dataFile = pkgs.lib.mapAttrs' (name: appName: {
        name = "applications/${name}.desktop";
        value.text = ''
            [Desktop Entry]
            Type=Application
            Name=${appName}
            Hidden=true
        '';
    }) hiddenDesktops;

    # GTK
    gtk = {
        enable = true;
        colorScheme = "dark";
        theme.name = "catppuccin-mocha-mauve-standard";
        iconTheme.name = "Papirus-Dark";
        cursorTheme.name = "GoogleDot-Black";
        font.name = "JetBrainsMono Nerd Font";
        font.size = 12;

        gtk4 = {
            enable = true;
            theme = config.gtk.theme;
        };
    };

    # Programs & Packages
    programs.git = {
        enable = true;
        settings.user = { 
            name = "Better Call Sarah";
            email = "bcsarah@proton.me";
        };
    };

    home.packages = with pkgs; [
        # CLI
        wget bat eza fzf ripgrep ncdu zip unzip
        
        # Tools
        tmux btop yazi lazygit bluetui syncthing
        fastfetch cmatrix asciiquarium cowsay cava

        # Coding
        opencode python3 nodejs gcc gnumake
        lua-language-server pyright clang-tools vscode-langservers-extracted

        # GUI
        firefox pavucontrol mpv imv

        # WM
        foot dunst brightnessctl libnotify
        (rofi.override { plugins = [ rofi-emoji rofi-calc ]; })
        swaylock-effects swayidle swaybg wlsunset waybar wl-clipboard grim slurp wf-recorder xwayland-satellite
        noctalia

        # Themes
        (catppuccin-gtk.override { variant = "mocha"; accents = [ "mauve" ]; size = "standard"; })
        papirus-icon-theme google-cursor
    ];
}
