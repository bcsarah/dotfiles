{ pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    # Services & Programs
    programs.fish.enable = true;
    programs.neovim.enable = true;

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

    # WM / DM
    services.displayManager.ly.enable = true;
    programs.hyprland.enable = true;

    # Environment Packages
    environment.systemPackages = with pkgs; [ ];

    # Fonts
    fonts.packages = with pkgs; [
        noto-fonts-cjk-sans
        nerd-fonts.jetbrains-mono
        noto-fonts-color-emoji
        corefonts
    ];
}
