{ pkgs, ... }:

{
    nixpkgs.config.allowUnfree = true;

    # Services & Programs
    security.pam.services.swaylock = {};
    programs.fish.enable = true;
    programs.neovim.enable = true;
    programs.steam.enable = true;
    programs.dconf.enable = true;


    # WM / DM
    services.displayManager.ly.enable = true;
    programs.mango.enable = true;
    programs.niri.enable = true;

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
