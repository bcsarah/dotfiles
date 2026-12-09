{ config, pkgs, ... }:

let
    homeDirectory = "${config.home.homeDirectory}";
    dotfiles = "${homeDirectory}/dotfiles";
    createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;

    configs = [
        "alacritty"
        "bspwm"
        "sxhkd"
        "rofi"
        "picom"
        "dunst"
        "fish"
        "nvim"
        "tmux"
        "ranger"
        "fastfetch"
    ];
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

    # Config Files
    xdg.configFile = builtins.listToAttrs (
        builtins.map (name: {
            name = name;
            value.source = createSymlink "${dotfiles}/${name}";
        }) configs
    );

    # GTK
    gtk = {
        enable = true;
        theme.name = "adw-gtk3-dark";
        iconTheme.name = "Papirus-Dark";
        cursorTheme.name = "GoogleDot-Black";
        font.name = "JetBrainsMono Nerd Font Regular";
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
        wget bat tree fzf ripgrep zip unzip
        
        # Tools
        fastfetch tmux btop ranger cmus ncdu lazygit

        # Coding
        opencode python3 gcc gnumake nodejs cargo

        # GUI
        firefox pavucontrol mpv imv

        # WM
        alacritty dunst picom sxhkd

        # Rofi
        (rofi.override {
            plugins = [ rofi-emoji rofi-calc ];
        })

        # Xorg
        xwallpaper xclip maim redshift brightnessctl

        # Icons
        papirus-icon-theme adw-gtk3 google-cursor
    ];
}
