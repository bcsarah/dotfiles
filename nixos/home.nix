{ config, ... }:

let
    homeDirectory = "${config.home.homeDirectory}";
    dotfiles = "${homeDirectory}/dotfiles";
    createSymlink = path: config.lib.file.mkOutOfStoreSymlink path;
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
    xdg.configFile = {
        "alacritty".source = createSymlink "${dotfiles}/alacritty";
        "bspwm".source     = createSymlink "${dotfiles}/bspwm";
        "sxhkd".source     = createSymlink "${dotfiles}/sxhkd";
        "rofi".source      = createSymlink "${dotfiles}/rofi";
        "picom".source     = createSymlink "${dotfiles}/picom";
        "dunst".source     = createSymlink "${dotfiles}/dunst";
        "fish".source      = createSymlink "${dotfiles}/fish";
        "nvim".source      = createSymlink "${dotfiles}/nvim";
        "tmux".source      = createSymlink "${dotfiles}/tmux";
        "ranger".source    = createSymlink "${dotfiles}/ranger";
        "fastfetch".source = createSymlink "${dotfiles}/fastfetch";
    };
}
