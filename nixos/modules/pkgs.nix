{ pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    # Services & Programs
    security.pam.services.i3lock.enable = true;
    programs.fish.enable = true;
    programs.neovim.enable = true;
    programs.dconf.enable = true;

    # Flatpak
    services.flatpak = {
        enable = true;
        packages = [
            "com.valvesoftware.Steam"
            "sh.ppy.osu"
            #"org.vinegarhq.Sober"
            #"com.fightcade.Fightcade"
        ];
    };

    # XDG Portal
    xdg.portal = {
        enable = true;
        config.common.default = "*";
        extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    };

    # WM / DM
    services.displayManager.ly.enable = true;
    services.xserver = {
        enable = true;
        xkb = {
            layout = "us";
            variant = "intl";
            #options = "caps:escape";
        };

        excludePackages = with pkgs; [ xterm ];
        windowManager.bspwm.enable = true;
    };

    # Environment Packages
    environment.systemPackages = with pkgs; [
        evtest
        usbutils
    ];

    # Fonts
    fonts.packages = with pkgs; [
        noto-fonts-cjk-sans
        nerd-fonts.jetbrains-mono
        noto-fonts-color-emoji
        corefonts
    ];
}
