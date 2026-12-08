{ pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    # Enables
    programs.neovim.enable = true;
    programs.fish.enable = true;
    services.gvfs.enable = true;

    # Flatpak
    services.flatpak = {
        enable = true;

        packages = [
            "com.valvesoftware.Steam"
            "sh.ppy.osu"
            "org.vinegarhq.Sober"
            "com.fightcade.Fightcade"
        ];
    };

    # XDG Portal
    xdg.portal = {
        enable = true;
        config.common.default = "*";

        extraPortals = with pkgs; [
            xdg-desktop-portal-gtk
        ];
    };

    # Display Manager
    services.displayManager.ly.enable = true;

    # X
    services.xserver = {
        enable = true;
        xkb = {
            layout = "us";
            variant = "intl";
        };

        windowManager.bspwm.enable = true;
    };

    # Packages
    environment.systemPackages = with pkgs; [

        # CLI
        wget
        git
        bat
        tree
        fzf
        ripgrep
        zip
        unzip

        # Tools
        fastfetch
        tmux
        btop
        ranger
        cmus
        ncdu
        lazygit
        playerctl
	    syncthing
        ffmpeg-full
        eyed3

        # Coding
        opencode
        python3
        nodejs
        gcc
        gnumake
        cargo

        # GUI
        firefox
        libreoffice
        pavucontrol
        mpv
        imv

        # WM
        alacritty
        pcmanfm
        dunst
        picom
        sxhkd

        (rofi.override {
            plugins = [
                rofi-emoji
                rofi-calc 
            ];
        })

        # Xorg
        i3lock
        xwallpaper
        xclip
        maim
        redshift
        brightnessctl

        # Icons
        papirus-icon-theme
        adw-gtk3
        google-cursor
        nwg-look
    ];

    # Fonts
    fonts.packages = with pkgs; [
        noto-fonts-cjk-sans
        nerd-fonts.jetbrains-mono
        noto-fonts-color-emoji
        corefonts
    ];
}
