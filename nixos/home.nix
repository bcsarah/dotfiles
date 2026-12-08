{ config, ... }:

{
    home.username = "bcsarah";
    home.homeDirectory = "/home/bcsarah";
    home.stateVersion = "26.11";

    # User Dirs
    xdg.userDirs = {
        enable = true;
        createDirectories = true;

        desktop = null;
        documents = "${config.home.homeDirectory}/docs";
        download = "${config.home.homeDirectory}/downloads";
        music = "${config.home.homeDirectory}/music";
        pictures = "${config.home.homeDirectory}/images";
        videos = "${config.home.homeDirectory}/videos";
        projects = null;
        templates = null;
        publicShare = null;
    };

    # Symbolic Links
    xdg.configFile = {
        "alacritty".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/alacritty";

        "bspwm".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/bspwm";

        "sxhkd".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/sxhkd";

        "dunst".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/dunst";

        "fastfetch".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/fastfetch";

        "fish".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/fish";

        "nvim".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/nvim";

        "picom".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/picom";

        "ranger".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/ranger";

        "rofi".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/rofi";

        "tmux".source =
            config.lib.file.mkOutOfStoreSymlink
                "${config.home.homeDirectory}/dotfiles/tmux";
    };
}
