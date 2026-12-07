{ config, pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;


    # Enables
    programs.neovim.enable = true;
    programs.zsh.enable = true;
    services.gvfs.enable = true;


    # Display Manager / Window Manager
    services.displayManager.ly.enable = true;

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


        # Coding
        gcc
        gnumake

        # GUI
        firefox
        libreoffice
        pavucontrol
        mpv
        imv

        # WM
        alacritty
        pcmanfm
        rofi
        dunst
        picom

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
