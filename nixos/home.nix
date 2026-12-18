{ config, pkgs, ... }:

let
    homeDirectory = "${config.home.homeDirectory}";
    dotfiles = "${homeDirectory}/dotfiles";
    createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;

    configs = [
        "kitty"
        "bspwm"
        "sxhkd"
        "rofi"
        "picom"
        "polybar"
        "dunst"
        "fish"
        "nvim"
        "tmux"
        "ranger"
        "fastfetch"
    ];

    hiddenDesktops = {
        btop = "btop";
        nvim = "Neovim";
        ranger = "Ranger";
        redshift = "Redshift";
        redshift-gtk = "Redshift GTK";
        rofi = "Rofi";
        rofi-theme-selector = "Rofi Theme Selector";
        mpv = "mpv";
        nixos-manual = "NixOS Manual";
        syncthing-ui = "Syncthing Web UI";
        "org.pulseaudio.pavucontrol" = "Volume Control";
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

    # Ranger .desktop
    xdg.desktopEntries.ranger = {
        name = "Ranger";
        exec = "kitty -e ranger %U";
        terminal = false;
        icon = "utilities-terminal";
        categories = [ "System" "FileManager" ];
        mimeType = [ "inode/directory" ];
    };

    # Default Applicattions
    xdg.mimeApps = {
        enable = true;

        defaultApplications = {
            "text/html"              = "firefox.desktop";
            "x-scheme-handler/http"  = "firefox.desktop";
            "x-scheme-handler/https" = "firefox.desktop";
            "inode/directory"        = "ranger.desktop";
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
        theme.name = "adw-gtk3-dark";
        iconTheme.name = "Papirus-Dark";
        cursorTheme.name = "GoogleDot-Black";
        font.name = "JetBrainsMono Nerd Font Regular";
        font.size = 12;
    };

    # Programs & Packages
    programs.firefox = {
        enable = true;
    };

    programs.git = {
        enable = true;
        settings.user = { 
            name = "Better Call Sarah";
            email = "bcsarah@proton.me";
        };
    };

    home.packages = with pkgs; [
        # CLI
        wget bat eza zoxide fzf ripgrep zip unzip
        
        # Tools
        fastfetch tmux btop ranger lazygit bluetui syncthing

        # Coding
        opencode python3 gcc gnumake

        # LSP
        lua-language-server nil pyright clang-tools vscode-langservers-extracted

        # GUI
        pavucontrol mpv imv

        # WM
        kitty dunst brightnessctl libnotify

        # Rofi
        (rofi.override {
            plugins = [ rofi-emoji rofi-calc ];
        })

        # Xorg
        i3lock xss-lock xidlehook xwallpaper polybar xclip picom maim redshift #ffmpeg-full

        # Wayland
        #swaylock swaybg wl-clipboard wlsunset wl-xsatellite wf-recorder

        # Icons
        papirus-icon-theme adw-gtk3 google-cursor
    ];
}
